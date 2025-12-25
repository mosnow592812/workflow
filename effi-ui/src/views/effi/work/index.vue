<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="工作标题" prop="title">
        <el-input
          v-model="queryParams.title"
          placeholder="请输入工作标题"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="工种类型" prop="typeId">
        <el-select v-model="queryParams.typeId" filterable placeholder="请选择工种类型">
          <el-option
            v-for="dict in effi_type"
            :key="dict.id"
            :label="dict.title"
            :value="dict.id"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="工作人员" prop="deviceId">
        <el-select v-model="queryParams.deviceId" filterable placeholder="请选择工作人员">
          <el-option
            v-for="dict in effi_tq_devices"
            :key="dict.id"
            :label="dict.device_name"
            :value="dict.id"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="工作场地" prop="spaceId">
        <el-select v-model="queryParams.spaceId" filterable placeholder="请选择工作场地">
          <el-option
            v-for="dict in effi_tq_fence"
            :key="dict.title"
            :label="dict.title"
            :value="dict.id"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="开始时间" prop="startTime">
        <el-date-picker clearable
                        v-model="queryParams.startTime"
                        type="date"
                        value-format="yyyy-MM-dd"
                        placeholder="请选择开始时间">
        </el-date-picker>
      </el-form-item>
      <el-form-item label="结束时间" prop="endTime">
        <el-date-picker clearable
                        v-model="queryParams.endTime"
                        type="date"
                        value-format="yyyy-MM-dd"
                        placeholder="请选择结束时间">
        </el-date-picker>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="primary"
          plain
          icon="el-icon-plus"
          size="mini"
          @click="handleAdd"
          v-hasPermi="['effi:work:add']"
        >新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="el-icon-edit"
          size="mini"
          :disabled="single"
          @click="handleUpdate"
          v-hasPermi="['effi:work:edit']"
        >修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="el-icon-delete"
          size="mini"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['effi:work:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['effi:work:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="workList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="ID" align="center" prop="id" />
      <el-table-column label="工作标题" align="center" prop="title" />
      <el-table-column label="工种名称" align="center" prop="jobTitle"  width="100" >
        <template slot-scope="scope">
          <el-tag type="danger" size="medium" hit>{{scope.row.jobTitle}}</el-tag>
        </template>
      </el-table-column>
      <!-- <el-table-column label="工种职责" align="center" prop="job"/> -->
      <el-table-column label="设备名称" align="center" prop="deviceName" width="130">
        <template slot-scope="scope">
          <el-tooltip class="item" effect="dark" :content="dd" v-for="dd in scope.row.deviceName" :key="dd.id" placement="right-end">
            <el-tag type="success" size="mini" hit>{{dd}}</el-tag>
          </el-tooltip>
        </template>
      </el-table-column>
      <el-table-column label="工作围栏" align="center" prop="fenceName">
        <template slot-scope="scope">
          <el-dropdown trigger="hover">
            <span class="el-dropdown-link">
              {{scope.row.title}}<i v-if="scope.row.spaceList != null" class="el-icon-arrow-down el-icon--right"></i>
            </span>
            <el-dropdown-menu slot="dropdown">
              <el-dropdown-item v-for="item in scope.row.spaceList" :key="item.id">{{item.title}}</el-dropdown-item>
            </el-dropdown-menu>
          </el-dropdown>

        </template>
      </el-table-column>
      <el-table-column label="预计天数" align="center" width="100">
        <template slot-scope="scope">
          <el-tag  :disable-transitions="true">
            {{scope.row.projectedTime}}天
          </el-tag>
        </template>
      </el-table-column>
      <!-- <el-table-column label="计划天数" align="center" prop="workDays"/> -->
      <!-- <el-table-column label="数据" align="center" prop="fenceJson" /> -->
      <el-table-column label="开始时间" align="center" prop="startTime" width="130">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.startTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="结束时间" align="center" prop="endTime" width="130">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.endTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <!-- <el-table-column label="状态" align="center" key="status" width="150">
        <template slot-scope="scope">
          <el-switch
            v-model="scope.row.status"
            active-value="0"
            inactive-value="1"
            active-text="已完成"
            inactive-text="未完成"
            @change="handleStatusChange(scope.row)"
          ></el-switch>
        </template>
      </el-table-column> -->
      <el-table-column label="备注" align="center" prop="remark" />
      <el-table-column label="工作分析" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="queryData(scope.row)"
          >工作分析</el-button>
          <!-- <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['effi:work:remove']"
          >删除</el-button> -->
        </template>
      </el-table-column>
    </el-table>

    <pagination
      v-show="total>0"
      :total="total"
      :page.sync="queryParams.pageNum"
      :limit.sync="queryParams.pageSize"
      @pagination="getList"
    />

    <el-dialog title="工作分析" :visible.sync="workCheck" width="800px" append-to-body>
      <div class="progress" v-if="queryLoading">
        <el-progress type="circle" :percentage="duration" color="#f56c6c"></el-progress>
      </div>
      <div v-else>
        <div v-for="(item,deviceName) in processedData" :key="deviceName">
          <el-descriptions :title="deviceName">
              <el-descriptions-item label="设备名">石景山捡垃圾一 77903</el-descriptions-item>
              <el-descriptions-item label="手机号">18100000000</el-descriptions-item>
              <el-descriptions-item label="居住地">苏州市</el-descriptions-item>
              <el-descriptions-item label="备注">
                <el-tag size="small">学校</el-tag>
              </el-descriptions-item>
              <el-descriptions-item label="联系地址">江苏省苏州市吴中区吴中大道 1188 号</el-descriptions-item>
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
    </el-dialog>

    <el-drawer
      title="工作分析"
      :visible.sync="drawer"
      direction="rtl"
      size="70%">
      <div v-if="!workData">
        <el-empty description="没有该员工在当前工作区域的记录">
        </el-empty>
      </div>
      <div v-for="(item,deviceName) in processedData" :key="deviceName" v-else class="draw-work-wrap">
        <el-descriptions :title="deviceName">
            <el-descriptions-item label="分析总结">
                <el-alert
                    title="暂无分析总结......"
                    type="error">
                  </el-alert>
            </el-descriptions-item>
        </el-descriptions>
       <el-descriptions :title="dd" v-for="(tem,dd) in item" :key="tem.title" border>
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
    </el-drawer>

    <!-- 添加或修改工作内容（员工/工种/围栏）对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="800px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="120px">

        <el-form-item label="工作标题" prop="title">
          <el-input v-model="form.title" placeholder="请输入工作标题" />
        </el-form-item>

        <el-form-item label="工种类型" prop="typeId">
          <el-select v-model="form.typeId" filterable placeholder="请选择工种类型" >
            <el-option
              v-for="dict in effi_type"
              :key="dict.id"
              :label="dict.title"
              :value="dict.id"
            />
          </el-select>
        </el-form-item>

        <el-form-item label="工作人员" prop="deviceId">
          <el-select v-model="form.deviceId" filterable placeholder="请选择工作人员" multiple>
            <el-option
              v-for="dict in effi_tq_devices"
              :key="dict.id"
              :label="dict.device_name"
              :value="dict.id"
            />
          </el-select>
        </el-form-item>

        <el-form-item label="工作场地" prop="spaceId">
          <el-select v-model="form.spaceId" filterable placeholder="请选择工作场地" multiple :multiple-limit="selectLImit">
            <el-option
              v-for="dict in effi_tq_fence"
              :key="dict.title"
              :label="dict.title"
              :value="dict.id"
            />
          </el-select>
        </el-form-item>

        <el-form-item label="开始时间" prop="startTime">
          <el-date-picker clearable
                          v-model="form.startTime"
                          type="date"
                          value-format="yyyy-MM-dd"
                          placeholder="请选择开始时间">
          </el-date-picker>
        </el-form-item>

        <el-form-item label="结束时间" prop="endTime">
          <el-date-picker clearable
                          v-model="form.endTime"
                          type="date"
                          value-format="yyyy-MM-dd"
                          placeholder="请选择结束时间">
          </el-date-picker>
        </el-form-item>

        <el-form-item label="备注" prop="remark">
          <el-input v-model="form.remark" type="textarea" placeholder="请输入内容" />
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>
  </div>
</template>
<script>
import { listWork, getWork, delWork, addWork, updateWork, getWorkeffi_type,
  getWorkeffi_tq_devices, getWorkeffi_tq_fence, queryWorkAnalyzeInfo  } from "@/api/effi/work";

export default {
  name: "Work",
  data() {
    return {
      workTime: 8,
      // 遮罩层
      loading: true,
      // 选中数组
      ids: [],
      // 非单个禁用
      single: true,
      // 非多个禁用
      multiple: true,
      // 显示搜索条件
      showSearch: true,
      // 总条数
      total: 0,
      // 工作内容（员工/工种/围栏）表格数据
      workList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      workCheck: false,
      queryLoading: true,// 工作分析加载
      duration: 0,// 分析时间
      processedData: {},// 处理后的分析数据
      effi_type: [], // 工种类型
      effi_tq_devices: [], // 工作人员
      effi_tq_fence: [], // 工作场地
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        title: null,
        typeId: null,
        deviceId: null,
        spaceId: null,
        startTime: null,
        endTime: null,
      },
      selectLImit: 5,
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        title: [
          { required: true, message: "工作标题不能为空", trigger: "blur" }
        ],
        typeId: [
          { required: true, message: "工种类型不能为空", trigger: "change" }
        ],
        deviceId: [
          { required: true, message: "工作人员不能为空", trigger: "change" }
        ],
        spaceId: [
          { required: true, message: "工作场地不能为空", trigger: "change" }
        ],
      },
      // 工作分析
      drawer: false,
      queryLoading: false,
      duration: 0,
      workData: false,
      processedData: {},
      defaultOutFence: ''
    };
  },
  created() {
    this.getList();
    this.geteffi_typeList();
    this.geteffi_tq_devicesList();
    this.geteffi_tq_fenceList();
  },
  methods: {
    /** 查询工作内容（员工/工种/围栏）列表 */
    getList() {
      this.loading = true;
      listWork(this.queryParams).then(response => {
        response.rows.map(r=>{
          r.deviceName = r.deviceName.split(',');
        })
        this.workList = response.rows;
        console.log(this.workList)
        this.total = response.total;
        this.loading = false;
      });
    },
    // 取消按钮
    cancel() {
      this.open = false;
      this.reset();
    },
    // 表单重置
    reset() {
      this.form = {
        id: null,
        title: null,
        typeId: null,
        deviceId: null,
        spaceId: null,
        startTime: null,
        endTime: null,
        remark: null,
        createBy: null,
        createTime: null,
        updateBy: null,
        updateTime: null
      };
      this.resetForm("form");
    },
    /** 搜索按钮操作 */
    handleQuery() {
      this.queryParams.pageNum = 1;
      this.getList();
    },
    /** 重置按钮操作 */
    resetQuery() {
      this.resetForm("queryForm");
      this.handleQuery();
    },
    // 多选框选中数据
    handleSelectionChange(selection) {
      this.ids = selection.map(item => item.id)
      this.single = selection.length!==1
      this.multiple = !selection.length
    },
    /** 新增按钮操作 */
    handleAdd() {
      this.reset();
      this.open = true;
      this.title = "添加工作内容（员工/工种/围栏）";
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const id = row.id || this.ids
      getWork(id).then(response => {
        this.form = response.data;
        this.form.deviceId = this.form.deviceId?.split(",").map(function(inum){
          return+inum;
        });
        this.form.spaceId = this.form.spaceId?.split(",").map(function(inum){
          return+inum;
        });
        this.open = true;
        this.title = "修改工作内容（员工/工种/围栏）";
      });
    },
    geteffi_typeList() {
      getWorkeffi_type().then(response => {
        this.effi_type = response.data;
      });
    },
    geteffi_tq_devicesList() {
      getWorkeffi_tq_devices().then(response => {
        this.effi_tq_devices = response.data;
      });
    },
    geteffi_tq_fenceList() {
      getWorkeffi_tq_fence().then(response => {
        this.effi_tq_fence = response.data;
      });
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          this.form.deviceId = this.form.deviceId.join(",");
          this.form.spaceId = this.form.spaceId.join(",");
          if (this.form.id != null) {
            updateWork(this.form).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            this.form.spaceId = this.form.spaceId.join(",");
            addWork(this.form).then(response => {
              this.$modal.msgSuccess("新增成功");
              this.open = false;
              this.getList();
            });
          }
        }
      });
    },
    /** 删除按钮操作 */
    handleDelete(row) {
      const ids = row.id || this.ids;
      this.$modal.confirm('是否确认删除工作内容（员工/工种/围栏）编号为"' + ids + '"的数据项？').then(function() {
        return delWork(ids);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('effi/work/export', {
        ...this.queryParams
      }, `work_${new Date().getTime()}.xlsx`)
    },
    // 用户状态修改
    handleStatusChange(row) {
      console.log(row.status)
      let text = row.status === "0" ? "完成" : "重启";
      this.$modal.confirm('确认要"' + text + '"工作吗？').then(function() {
        // return changeUserStatus(row.userId, row.status);
        return updateWork({id:row.id,status: row.status});
      }).then(() => {
        this.$modal.msgSuccess(text + "成功");
      }).catch(function() {
        row.status = row.status === "0" ? "1" : "0";
      });
    },
    checkWork(row){
      // this.workCheck = true
      // this.queryLoading = true
      // this.duration = 0
      // 处理延时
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
      queryWorkAnalyzeInfo(row.id).then(response=>{
        let data = response.rows
        console.log(data)
        if(data.length > 0){
          // data.forEach(item=>{
          //   const deviceName = item.deviceName
          //   if(!doneData[deviceName]){
          //     doneData[deviceName] = {}
          //   }
          //   const date = item.alarmTime.split(' ')[0] // 截取日期
          //   if(!doneData[deviceName][date]){
          //     // doneData[deviceName][date] = []
          //     doneData[deviceName][date] = {} // 尝试存对象记录提醒次数、统计时间总数
          //   }

          //   // doneData[deviceName][date].push(item)
          // })
          // this.processedData = doneData
          // console.log(doneData)
        }
      })
    },
    // 工作分析
    queryData(row){
      this.drawer = true
      console.log(row)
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
        queryWorkAnalyzeInfo(row.id).then(response=>{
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
                console.log(aa)
                if(aa.length > 0 && item.alarmType === 'out_fence'){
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
                console.log(doneData)
              }
              // this.processedData = doneData
              // console.log(this.processedData)
              this.sortDataAsc(doneData)
            }else{
              this.workData = false
                console.log('今日未进入围栏工作')
            }
        })
      },
      sortDataAsc(data){
        let newData = {}
        let newObj = {}
        const key1 = Object.keys(data)[0]
        const keys = Object.keys(data[key1])
        const val = data[key1]
        keys.sort((a,b)=> new Date(a) - new Date(b))
        keys.forEach(k=>{
          newObj[k] = val[k]
        })
        newData[key1] = newObj
        this.processedData = newData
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
<style scoped>
  .progress {
    text-align: center;
  }
  .el-dropdown-link {
      cursor: pointer;
      color: #409EFF;
    }
    .el-icon-arrow-down {
      font-size: 12px;
    }
  .draw-work-wrap {
    padding: 0 20px 20px 20px;
  }
</style>
