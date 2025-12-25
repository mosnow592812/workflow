<template>
  <div class="app-container">
    <div class="progress" v-if="queryLoading">
      <el-progress type="circle" :percentage="duration" color="#f56c6c"></el-progress>
    </div>
    <div v-else>
      <div v-if="!workData">
        <el-empty description="没有该员工在当前工作区域的记录">
        </el-empty>
      </div>
      <div v-for="(item,deviceName) in processedData" :key="deviceName" v-else>
        <el-descriptions :title="deviceName">
            <el-descriptions-item label="分析总结">


            </el-descriptions-item>
        </el-descriptions>
       <el-descriptions :title="dd" v-for="(tem,dd) in item" border>
            <el-descriptions-item label="总工作时长">{{totalWorkTime(tem.firstInFence,tem.lastOutFence)}}</el-descriptions-item>
            <el-descriptions-item label="实际工作时长">{{stopTotalTimeHandle(tem.fenceTotalTime)}}</el-descriptions-item>
            <el-descriptions-item label="实际工作百分比">
              <el-tag v-if="workPercentHandle(tem.firstInFence,tem.lastOutFence,tem.fenceTotalTime) > 60">{{workPercentHandle(tem.firstInFence,tem.lastOutFence,tem.fenceTotalTime)+'%'}}</el-tag>
              <el-tag v-else type="danger" effect="dark">{{workPercentHandle(tem.firstInFence,tem.lastOutFence,tem.fenceTotalTime)+'%'}}</el-tag>
            </el-descriptions-item>
            <el-descriptions-item label="最早进围栏">{{tem.firstInFence || '06:00:00(默认)'}}</el-descriptions-item>
            <el-descriptions-item label="最晚出围栏">{{tem.lastOutFence || '18:30:00(默认)'}}</el-descriptions-item>
            <el-descriptions-item label="进出围栏次数">
              <el-tag type="info">{{tem.inFenceCount || 0}}次</el-tag>
              <el-tag type="info">{{tem.outFenceCount || 0}}次</el-tag>
            </el-descriptions-item>
            <el-descriptions-item label="出围栏次数">{{tem.outFenceCount || 0}}次</el-descriptions-item>
            <el-descriptions-item label="围栏内停留次数">{{tem.outFenceCount || 0}}次</el-descriptions-item>
            <el-descriptions-item label="围栏内停留时间">{{stopTotalTimeHandle(tem.fenceStopTotalTime)}}</el-descriptions-item>


        </el-descriptions>
       </div>
      <!-- <div>
        <div>第一天</div>
        最早进入围栏时间--警告表
        最晚出围栏时间--警告表
        持续多少时间
        这期间进出围栏多少次--警告表
        有多少次停留标记--警告表
      </div> -->
    </div>
  </div>
</template>

<script>
  import { time } from "echarts";
import { queryWorkAnalyzeInfo } from "@/api/effi/work";

  export default {
    name: "workAnalysis",
    data() {
      return {
        queryLoading: false,
        duration: 0,
        workData: false,
        processedData: {},
        defaultOutFence: ''
      };
    },
    created() {
      console.log(this.$route.params)
      this.queryData(this.$route.params.workId)
    },
    methods: {
      queryData(workId){
        // this.queryLoading = true
        // this.duration = 0
        // // 处理延时
        // const interval = setInterval(()=>{
        //   if(this.duration>=100){
        //      clearInterval(interval)
        //       this.queryLoading = false
        //   }
        //   this.duration += 20
        // },1000)
        // 处理数据
        var devices = []

        var doneData = {}
        queryWorkAnalyzeInfo(workId).then(response=>{
          let alarmList = response.data.alarmList
          let stopList = response.data.stopList
          let tripList = response.data.tripList
          var aa = [] // 临时存每天的数据
          if(alarmList.length > 0){ // 处理警告数据
            this.workData = true
            for (var i = 0; i < alarmList.length; i++) {
              var item = alarmList[i];
              // console.log('类型：'+ item.alarmType + '-----时间：'+item.alarmTime)
                const deviceName = item.deviceName
                if(!doneData[deviceName]){ doneData[deviceName] = {} }
                const date = item.alarmTime.split(' ')[0] // 截取日期
                if(!doneData[deviceName][date]){
                  // doneData[deviceName][date] = []
                  doneData[deviceName][date] = {
                    inFenceCount : 0,
                    outFenceCount : 0,
                    fenceTotalTime: 0, // 围栏内时间
                    fenceStopTotalTime: 0, // 围栏内停留时间
                    firstInFence: '',
                    lastOutFence: '',
                    alarmList: []
                  } // 尝试存对象记录提醒次数、统计时间总数
                }
                if(item.alarmType == 'in_fence'){
                  doneData[deviceName][date].inFenceCount++
                  doneData[deviceName][date].firstInFence = doneData[deviceName][date].firstInFence.length == 0
                                                    ? item.alarmTime : doneData[deviceName][date].firstInFence
                  if(aa.length === 0){
                    doneData[deviceName][date].alarmList.push({alarmMsg:item.alarmMsg,alarmTime:item.alarmTime,alarmType:item.alarmType})
                    aa.push({type: 'in_fence',time:item.alarmTime})
                  }else if(aa.length > 0){
                    let inTime = aa[aa.length - 1].time.split(' ')[0] // 最后一条数据
                    let outTime = item.alarmTime.split(' ')[0]       // 当前数据
                    // console.log('in_fence============='+inTime+'---'+outTime)
                    // console.log('判定-----------'+(inTime === outTime))
                    if(inTime === outTime){
                      if(aa[aa.length - 1].type == 'out_fence'){ // 最后一条数据如果是出围栏，直接插入数据
                        doneData[deviceName][date].alarmList.push({alarmMsg:item.alarmMsg,alarmTime:item.alarmTime,alarmType:item.alarmType})
                        aa.push({type: 'in_fence',time:item.alarmTime})
                      }
                    }else{
                      aa = [] //当前数据和前一条数据时间非同一天，清空
                      aa.push({type: 'in_fence',time:item.alarmTime})
                    }
                  }
                  // if(aa.length === 0 || (aa.length > 0 && aa[aa.length - 1].type == 'out_fence')){
                  //   doneData[deviceName][date].alarmList.push({alarmMsg:item.alarmMsg,alarmTime:item.alarmTime,alarmType:item.alarmType})
                  //   aa.push({type: 'in_fence',time:item.alarmTime})
                  // }
                }

                if(item.alarmType === 'out_fence'){
                  let inTime = aa[aa.length - 1].time.split(' ')[0]
                  let outTime = item.alarmTime.split(' ')[0]
                  doneData[deviceName][date].outFenceCount++
                  doneData[deviceName][date].lastOutFence = item.alarmTime
                  if(aa.length > 0 && aa[aa.length - 1].type == 'in_fence'){
                    if(inTime===outTime){
                      doneData[deviceName][date].alarmList.push({alarmMsg:item.alarmMsg,alarmTime:item.alarmTime,alarmType:item.alarmType})
                      doneData[deviceName][date].fenceTotalTime += new Date(item.alarmTime)/1000 - new Date(aa[aa.length - 1].time)/1000
                      aa.push({type: 'out_fence',time:item.alarmTime})
                    }else{
                      aa = []
                    }
                  }
                }
                // console.log(doneData[deviceName][date].firstInFence+'------'+doneData[deviceName][date].lastOutFence)
              }
              this.processedData = doneData
              if(stopList.length > 0){ // 处理停留数据
                stopList.forEach(item=>{
                  const deviceName = item.deviceName
                  if(!doneData[deviceName]){
                    console.log('没数据')
                    return
                  }
                  const date = item.startTime.split(' ')[0] // 截取日期
                  if(!doneData[deviceName][date]){
                    doneData[deviceName][date] = {
                      inFenceCount : 0,
                      outFenceCount : 0,
                      fenceTotalTime: 0, // 围栏内时间
                      fenceStopTotalTime: 0, // 围栏内停留时间
                      firstInFence: '',
                      lastOutFence: '',
                      alarmList: []
                    } // 尝试存对象记录提醒次数、统计时间总数
                  }
                   doneData[deviceName][date].fenceStopTotalTime += item.stayTime
                   // console.log(date+'----'+item.stayTime+'----'+item.address)
                })
                // console.log(doneData)
              }
            }else{
              this.workData = false
                console.log('今日未进入围栏工作')
            }
        })
      },
    workPercentHandle(time1,time2,time3){
      if(time1 == '' && time2 == ''){
        return '0';
      }else{
        var diff = 0;
        if(time1 === ''){
          var toDay = new Date(time2);
          time1 = toDay.getFullYear() + '-' + (toDay.getMonth()+1) + '-' + toDay.getDate() + ' 06:00:00';
        }
        if(time2 === ''){
          var toDay = new Date(time1);
          time2 = toDay.getFullYear() + '-' + (toDay.getMonth()+1) + '-' + toDay.getDate() + ' 18:30:00';
        }
        diff = (new Date(time2).getTime() - new Date(time1).getTime()) / 1000;
        return ((time3 / diff) * 100).toFixed(2);
      }
    },
    stopTotalTimeHandle(time){
      return Math.floor(time / 3600).toString().padStart(2, '0')
        +':'+Math.floor((time % 3600) / 60).toString().padStart(2, '0')
        +':'+ (time % 60).toString().padStart(2, '0')
    },
    /** 计算今日总工作时间 */
    totalWorkTime(time1,time2){
      if(time1 == '' && time2 == ''){
        return '今日暂无巡查数据';
      }else{
        var diff = 0;
        if(time1 === ''){
          var toDay = new Date(time2);
          time1= toDay.getFullYear() + '-' + (toDay.getMonth()+1) + '-' + toDay.getDate() + ' 06:00:00';
        }
        if(time2 === ''){
          var toDay = new Date(time1);
          time2 = toDay.getFullYear() + '-' + (toDay.getMonth()+1) + '-' + toDay.getDate() + ' 18:30:00';
        }
        diff = (new Date(time2).getTime() - new Date(time1).getTime()) / 1000;
        return Math.floor(diff / 3600).toString().padStart(2, '0')
          +':'+Math.floor((diff % 3600) / 60).toString().padStart(2, '0')
          +':'+ (diff % 60).toString().padStart(2, '0')
      }
    }
    }
  };
</script>

<style>
</style>
