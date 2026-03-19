<template>
  <div class="app-container">
    <!-- 筛选区 -->
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="80px">
      <el-form-item label="员工姓名" prop="deviceName">
        <el-input
          v-model="queryParams.deviceName"
          placeholder="请输入员工姓名"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <!-- <el-form-item label="设备IMEI" prop="imei">
        <el-input
          v-model="queryParams.imei"
          placeholder="请输入设备IMEI"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item> -->
      <el-form-item label="工作区域" prop="fenceName">
        <el-input
          v-model="queryParams.fenceName"
          placeholder="请输入围栏/区域名称"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="统计日期" prop="dateRange">
        <el-date-picker
          v-model="dateRange"
          type="daterange"
          range-separator="至"
          start-placeholder="开始日期"
          end-placeholder="结束日期"
          value-format="yyyy-MM-dd"
          :picker-options="pickerOptions"
        />
      </el-form-item>
      <el-form-item label="时间配置" prop="restConfigId">
        <el-select v-model="queryParams.restConfigId" clearable placeholder="请选择午休配置（默认）">
          <el-option
            v-for="item in restConfigOptions"
            :key="item.id"
            :label="item.configName"
            :value="item.id"
          >
            <span>{{ item.configName }}</span>
            <span style="color:#999;font-size:12px;margin-left:8px;">
              工作：{{ item.workStart }}~{{ item.workEnd }} | 午休：{{ item.restStart }}~{{ item.restEnd }}
            </span>
          </el-option>
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <!-- 工具栏 -->
    <el-row :gutter="10" class="mb8">
      <!-- <el-col :span="1.5">
        <el-button type="warning" plain icon="el-icon-download" size="mini" @click="handleExport">导出</el-button>
      </el-col> -->
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <!-- 当前使用的配置说明 -->
    <el-alert
      v-if="currentConfig"
      :title="currentConfigDesc"
      type="info"
      :closable="false"
      style="margin-bottom:12px;"
      show-icon
    />

    <!-- 数据表格 -->
    <el-table
      v-loading="loading"
      :data="analysisList"
      stripe
      border
      @sort-change="handleSortChange"
    >
      <el-table-column label="编号"  type="index" align="center" width="50"/>
      <el-table-column label="员工姓名" align="center" prop="deviceName" min-width="100" />
      <!-- <el-table-column label="设备IMEI" align="center" prop="imei" min-width="130" /> -->
      <el-table-column label="工作区域" align="center" prop="fenceName" min-width="130">
        <template slot-scope="scope">
          <el-tag type="success" size="small">{{ scope.row.fenceName || '—' }}</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="当前工种" align="center" prop="jobTitle" min-width="120">
        <template slot-scope="scope">
          <el-tag type="primary" size="small">{{ scope.row.jobTitle || '—' }}</el-tag>
        </template>
      </el-table-column>

      <!-- <el-table-column label="任务名称" align="center" prop="taskName" min-width="130" show-overflow-tooltip /> -->
      <el-table-column label="进入次数" align="center" prop="enterCount" width="90">
        <template slot-scope="scope">
          <span class="count-badge enter">{{ scope.row.enterCount }}</span>
        </template>
      </el-table-column>
      <el-table-column label="离开次数" align="center" prop="exitCount" width="90">
        <template slot-scope="scope">
          <span class="count-badge exit">{{ scope.row.exitCount }}</span>
        </template>
      </el-table-column>
      <el-table-column label="工作时长" align="center" prop="workDurationStr" width="110">
        <template slot-scope="scope">
          <span class="duration-text work">{{ scope.row.workDurationStr || '00:00:00' }}</span>
        </template>
      </el-table-column>
      <el-table-column label="停留次数" align="center" prop="stopDurationStr" width="110">
        <template slot-scope="scope">
          <span class="duration-text stop">{{ scope.row.stopDurationStr || '00:00:00' }}</span>
        </template>
      </el-table-column>
      <!-- <el-table-column label="首次进入" align="center" prop="fenceEnterTime" width="155" />
      <el-table-column label="最后离开" align="center" prop="fenceExitTime" width="155" /> -->
      <el-table-column label="统计日期" align="center" prop="statDate" width="110" />
      <el-table-column label="操作" align="center" width="80" fixed="right">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-view"
            @click="handleDetail(scope.row)"
          >详情</el-button>
        </template>
      </el-table-column>
    </el-table>

    <!-- 详情对话框 -->
    <el-dialog
      :title="`${detailRow.deviceName} 在 ${detailRow.fenceName} 的工作详情`"
      :visible.sync="detailOpen"
      width="700px"
      append-to-body
    >
      <!-- <el-descriptions :column="2" border size="small" class="detail-desc">
        <el-descriptions-item label="员工姓名">{{ detailRow.deviceName }}</el-descriptions-item>
        <el-descriptions-item label="当前工种">{{ detailRow.jobTitle }}</el-descriptions-item>
        <el-descriptions-item label="工作区域">{{ detailRow.fenceName }}</el-descriptions-item>
        <el-descriptions-item label="任务名称">{{ detailRow.taskName }}</el-descriptions-item>
        <el-descriptions-item label="进入围栏次数">
          <el-tag type="success">{{ detailRow.enterCount }} 次</el-tag>
        </el-descriptions-item>
        <el-descriptions-item label="离开围栏次数">
          <el-tag type="danger">{{ detailRow.exitCount }} 次</el-tag>
        </el-descriptions-item>
        <el-descriptions-item label="工作时长（去除午休）">
          <span class="duration-text work">{{ detailRow.workDurationStr }}</span>
        </el-descriptions-item>
        <el-descriptions-item label="停留总时长（去除午休）">
                  <span class="duration-text stop">{{ detailRow.stopDurationStr }}</span>
        </el-descriptions-item>
        <el-descriptions-item label="首次进入围栏">{{ detailRow.fenceEnterTime || '—' }}</el-descriptions-item>
        <el-descriptions-item label="最后离开围栏">{{ detailRow.fenceExitTime || '—' }}</el-descriptions-item>
      </el-descriptions> -->

      <!-- 说明 -->
      <!-- <el-divider content-position="left">统计说明</el-divider>
      <div class="stat-tips">
        <p>
          <i class="el-icon-time" style="color:#409EFF"></i>
          工作时间：<b>{{ currentConfig ? currentConfig.workStart : '--' }}</b> ~
          <b>{{ currentConfig ? currentConfig.workEnd : '--' }}</b>
        </p>
        <p>
          <i class="el-icon-remove-outline" style="color:#E6A23C"></i>
          午休时间（已排除）：<b>{{ currentConfig ? currentConfig.restStart : '--' }}</b> ~
          <b>{{ currentConfig ? currentConfig.restEnd : '--' }}</b>
        </p>
        <p>
          <i class="el-icon-info" style="color:#909399"></i>
          工作时长 = 首次进入围栏时间 ~ 最后离开围栏时间（已排除午休时段）
        </p>
        <p>
          <i class="el-icon-info" style="color:#909399"></i>
          若当天无离开记录，以下班时间 <b>{{ currentConfig ? currentConfig.workEnd : '--' }}</b> 作为离开时间
        </p>
      </div> -->
      <el-button @click="start">播放</el-button>
      <el-button @click="pause">暂停</el-button>
      <el-button @click="stop">停止</el-button>
      <baidu-map class="map-container" style="width: 100%;height: 400px;"
          :center="center" :zoom="15" @ready="handleMapReady">
          <!-- 路书插件 -->
          <bml-lushu
            :path="path"
            :icon="icon"
            :speed="speed"
            :rotation="true"
          ></bml-lushu>
          <!-- 轨迹线 -->
          <bm-polyline
            :path="polylinePath"
            stroke-color="#2c3e50"
            stroke-weight="4"
          ></bm-polyline>
        </baidu-map>
      <div slot="footer">
        <el-button @click="detailOpen = false">关 闭</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import {BaiduMap,BmlLushu} from 'vue-baidu-map'
import { listWorkAnalysis } from '@/api/effi/workAnalysis'
import { listRestConfig, getDefaultRestConfig } from '@/api/effi/restConfig'
import axios from 'axios'

export default {
  name: 'WorkAnalysis',
   components: {
      BmlLushu
    },
  data() {
    return {
      center: { lng: 116.40, lat: 39.99 },
          path: [ // 路书路径点
            {lng:116.183882,lat:39.887623},
            {lng:116.183882,lat:39.887623},
            {lng:116.183882,lat:39.887623},
            {lng:116.183882,lat:39.887623},
            {lng:116.183882,lat:39.887623},
            {lng:116.184325,lat:39.887755},
            {lng:116.184325,lat:39.887755},
            {lng:116.184853,lat:39.887618},
            {lng:116.184853,lat:39.887618},
            {lng:116.1854,lat:39.887522},
            {lng:116.1854,lat:39.887522},
            {lng:116.185958,lat:39.887472},
            {lng:116.185958,lat:39.887472},
            {lng:116.18665,lat:39.887455},
            {lng:116.187063,lat:39.887462},
            {lng:116.187523,lat:39.887478},
            {lng:116.188122,lat:39.887475},
            {lng:116.18895,lat:39.887492},
            {lng:116.189845,lat:39.887507},
            {lng:116.190723,lat:39.88752},
            {lng:116.191657,lat:39.887533},
            {lng:116.192473,lat:39.887548},
            {lng:116.193038,lat:39.887318},
            {lng:116.193368,lat:39.886908},
            {lng:116.19395,lat:39.886615},
            {lng:116.194495,lat:39.886318},
            {lng:116.194945,lat:39.885968},
            {lng:116.195355,lat:39.885647},
            {lng:116.195708,lat:39.885295},
            {lng:116.196147,lat:39.884955},
            {lng:116.196563,lat:39.884533},
            {lng:116.197378,lat:39.884183},
            {lng:116.198362,lat:39.883797},
            {lng:116.199125,lat:39.883703},
            {lng:116.199642,lat:39.883705},
            {lng:116.200115,lat:39.883712},
            {lng:116.200677,lat:39.883713},
            {lng:116.201355,lat:39.883713},
            {lng:116.202038,lat:39.883678},
            {lng:116.202758,lat:39.883633},
            {lng:116.203435,lat:39.883587},
            {lng:116.203982,lat:39.883757},
            {lng:116.204157,lat:39.884177},
            {lng:116.204368,lat:39.884577},
            {lng:116.204687,lat:39.884947},
            {lng:116.205045,lat:39.885337},
            {lng:116.20535,lat:39.885723},
            {lng:116.20535,lat:39.885723},
            {lng:116.20535,lat:39.885723},
            {lng:116.20535,lat:39.885723},
            {lng:116.20535,lat:39.885723},
            {lng:116.20535,lat:39.885723},
            {lng:116.20535,lat:39.885723},
            {lng:116.20535,lat:39.885723},
            {lng:116.20535,lat:39.885723},
            {lng:116.20535,lat:39.885723},
            {lng:116.20535,lat:39.885723},
            {lng:116.20535,lat:39.885723},
            {lng:116.20535,lat:39.885723},
            {lng:116.20535,lat:39.885723},
            {lng:116.20535,lat:39.885723},
            {lng:116.20535,lat:39.885723},
            {lng:116.20535,lat:39.885723},
            {lng:116.20535,lat:39.885723},
            {lng:116.20535,lat:39.885723},
            {lng:116.20535,lat:39.885723},
            {lng:116.205418,lat:39.885913},
            {lng:116.205418,lat:39.885913},
            {lng:116.205418,lat:39.885913},
            {lng:116.205418,lat:39.885913},
            {lng:116.205418,lat:39.885913},
            {lng:116.205418,lat:39.885913},
            {lng:116.205418,lat:39.885913},
            {lng:116.205418,lat:39.885913},
            {lng:116.205418,lat:39.885913},
            {lng:116.205418,lat:39.885913},
            {lng:116.205418,lat:39.885913},
            {lng:116.205418,lat:39.885913},
            {lng:116.205418,lat:39.885913},
            {lng:116.205418,lat:39.885913},
            {lng:116.205418,lat:39.885913},
            {lng:116.205418,lat:39.885913},
            {lng:116.205418,lat:39.885913},
            {lng:116.205418,lat:39.885913},
            {lng:116.205418,lat:39.885913},
            {lng:116.205418,lat:39.885913},
            {lng:116.205418,lat:39.885913},
            {lng:116.205418,lat:39.885913},
            {lng:116.205418,lat:39.885913},
            {lng:116.205418,lat:39.885913},
            {lng:116.205418,lat:39.885913},
            {lng:116.205418,lat:39.885913},
            {lng:116.205418,lat:39.885913},
            {lng:116.205418,lat:39.885913},
            {lng:116.205418,lat:39.885913},
            {lng:116.205615,lat:39.886235},
            {lng:116.205615,lat:39.886235},
            {lng:116.205615,lat:39.886235},
            {lng:116.205615,lat:39.886235},
            {lng:116.205615,lat:39.886235}
          ],
          polylinePath: [ // 轨迹线点
           {lng:116.183882,lat:39.887623},
           {lng:116.183882,lat:39.887623},
           {lng:116.183882,lat:39.887623},
           {lng:116.183882,lat:39.887623},
           {lng:116.183882,lat:39.887623},
           {lng:116.184325,lat:39.887755},
           {lng:116.184325,lat:39.887755},
           {lng:116.184853,lat:39.887618},
           {lng:116.184853,lat:39.887618},
           {lng:116.1854,lat:39.887522},
           {lng:116.1854,lat:39.887522},
           {lng:116.185958,lat:39.887472},
           {lng:116.185958,lat:39.887472},
           {lng:116.18665,lat:39.887455},
           {lng:116.187063,lat:39.887462},
           {lng:116.187523,lat:39.887478},
           {lng:116.188122,lat:39.887475},
           {lng:116.18895,lat:39.887492},
           {lng:116.189845,lat:39.887507},
           {lng:116.190723,lat:39.88752},
           {lng:116.191657,lat:39.887533},
           {lng:116.192473,lat:39.887548},
           {lng:116.193038,lat:39.887318},
           {lng:116.193368,lat:39.886908},
           {lng:116.19395,lat:39.886615},
           {lng:116.194495,lat:39.886318},
           {lng:116.194945,lat:39.885968},
           {lng:116.195355,lat:39.885647},
           {lng:116.195708,lat:39.885295},
           {lng:116.196147,lat:39.884955},
           {lng:116.196563,lat:39.884533},
           {lng:116.197378,lat:39.884183},
           {lng:116.198362,lat:39.883797},
           {lng:116.199125,lat:39.883703},
           {lng:116.199642,lat:39.883705},
           {lng:116.200115,lat:39.883712},
           {lng:116.200677,lat:39.883713},
           {lng:116.201355,lat:39.883713},
           {lng:116.202038,lat:39.883678},
           {lng:116.202758,lat:39.883633},
           {lng:116.203435,lat:39.883587},
           {lng:116.203982,lat:39.883757},
           {lng:116.204157,lat:39.884177},
           {lng:116.204368,lat:39.884577},
           {lng:116.204687,lat:39.884947},
           {lng:116.205045,lat:39.885337},
           {lng:116.20535,lat:39.885723},
           {lng:116.20535,lat:39.885723},
           {lng:116.20535,lat:39.885723},
           {lng:116.20535,lat:39.885723},
           {lng:116.20535,lat:39.885723},
           {lng:116.20535,lat:39.885723},
           {lng:116.20535,lat:39.885723},
           {lng:116.20535,lat:39.885723},
           {lng:116.20535,lat:39.885723},
           {lng:116.20535,lat:39.885723},
           {lng:116.20535,lat:39.885723},
           {lng:116.20535,lat:39.885723},
           {lng:116.20535,lat:39.885723},
           {lng:116.20535,lat:39.885723},
           {lng:116.20535,lat:39.885723},
           {lng:116.20535,lat:39.885723},
           {lng:116.20535,lat:39.885723},
           {lng:116.20535,lat:39.885723},
           {lng:116.20535,lat:39.885723},
           {lng:116.20535,lat:39.885723},
           {lng:116.205418,lat:39.885913},
           {lng:116.205418,lat:39.885913},
           {lng:116.205418,lat:39.885913},
           {lng:116.205418,lat:39.885913},
           {lng:116.205418,lat:39.885913},
           {lng:116.205418,lat:39.885913},
           {lng:116.205418,lat:39.885913},
           {lng:116.205418,lat:39.885913},
           {lng:116.205418,lat:39.885913},
           {lng:116.205418,lat:39.885913},
           {lng:116.205418,lat:39.885913},
           {lng:116.205418,lat:39.885913},
           {lng:116.205418,lat:39.885913},
           {lng:116.205418,lat:39.885913},
           {lng:116.205418,lat:39.885913},
           {lng:116.205418,lat:39.885913},
           {lng:116.205418,lat:39.885913},
           {lng:116.205418,lat:39.885913},
           {lng:116.205418,lat:39.885913},
           {lng:116.205418,lat:39.885913},
           {lng:116.205418,lat:39.885913},
           {lng:116.205418,lat:39.885913},
           {lng:116.205418,lat:39.885913},
           {lng:116.205418,lat:39.885913},
           {lng:116.205418,lat:39.885913},
           {lng:116.205418,lat:39.885913},
           {lng:116.205418,lat:39.885913},
           {lng:116.205418,lat:39.885913},
           {lng:116.205418,lat:39.885913},
           {lng:116.205615,lat:39.886235},
           {lng:116.205615,lat:39.886235},
           {lng:116.205615,lat:39.886235},
           {lng:116.205615,lat:39.886235},
           {lng:116.205615,lat:39.886235}
          ],
          speed: 15, // 播放速度（数值越大越快）
          icon: { // 自定义车辆图标
            url: 'http://api.map.baidu.com/library/LuShu/1.2/examples/car.png',
            size: { width: 16, height: 16 }
          },
      loading: false,
      showSearch: true,
      analysisList: [],
      restConfigOptions: [],
      currentConfig: null,
      dateRange: [],
      pickerOptions: {
        shortcuts: [
          {
            text: '今天',
            onClick(picker) {
              const now = new Date()
              picker.$emit('pick', [now, now])
            }
          },
          {
            text: '昨天',
            onClick(picker) {
              const d = new Date()
              d.setDate(d.getDate() - 1)
              picker.$emit('pick', [d, d])
            }
          },
          {
            text: '本周',
            onClick(picker) {
              const end = new Date()
              const start = new Date()
              start.setDate(start.getDate() - start.getDay() + 1)
              picker.$emit('pick', [start, end])
            }
          },
          {
            text: '本月',
            onClick(picker) {
              const end = new Date()
              const start = new Date(end.getFullYear(), end.getMonth(), 1)
              picker.$emit('pick', [start, end])
            }
          }
        ]
      },
      queryParams: {
        imei: null,
        deviceName: null,
        fenceName: null,
        startDate: null,
        endDate: null,
        taskId: null,
        restConfigId: null
      },
      // 详情弹窗
      detailOpen: false,
      detailRow: {}
    }
  },
  computed: {
    currentConfigDesc() {
      if (!this.currentConfig) return ''
      return `当前时间配置：【${this.currentConfig.configName}】上班 ${this.currentConfig.workStart}~${this.currentConfig.workEnd}，午休排除 ${this.currentConfig.restStart}~${this.currentConfig.restEnd}`
    }
  },
  created() {
    this.loadRestConfigs()
    // 默认查今天
    const today = this.formatDate(new Date())
    this.dateRange = [today, today]
    this.handleQuery()
  },
  methods: {
    convertPoint(point,BaiduMap){
      console.log(BaiduMap)
      // return new Promise((resolve) => {
      //     const convertor = new BaiduMap.Convertor();
      //     convertor.translate(
      //       [point],
      //       1, // WGS84源类型
      //       5, // BD09目标类型
      //       (data) => {
      //         if (data.status === 0) {
      //           resolve(data.points[0]);
      //         } else {
      //           reject(new Error(`转换失败，状态码：${data.status}`));
      //         }
      //       }
      //     );
      //   });
    },
    async batchConvert(points,BaiduMap){

      const batchSize = 10;// 批量转换坐标数量 最大10
      let results = [];// 转换后坐标
      console.log(axios())
      // axios.get('https://api.map.baidu.com/geoconv/v1/', {
      //   params: {
      //     from: 1,      // WGS84坐标
      //     to: 5,        // BD09坐标
      //     coords: '116.404,39.915;116.405,39.916',
      //     ak: 'YOUR_AK'
      //   }
      // }).then(res => {
      //   console.log("转换结果:", res.data.result);
      // });
      // for (let i = 0; i < points.length; i += batchSize) {
      //     const batch = points.slice(i, i + batchSize);
      //     const converted = await Promise.all(
      //       batch.map(point => this.convertPoint(point, BaiduMap))
      //     );
      //     results.push(...converted);
      //   }
        console.log(results)
        return results;
    },
    start() {
      // this.$refs.lushu.start();
       },
      pause() { this.$refs.lushu.pause(); },
      stop() { this.$refs.lushu.stop(); },
    async handleMapReady({ map, BaiduMap }) {
      // console.log(window.BaiduMap)
        console.log(BaiduMap.Convertor);
        // map.disableDoubleClickZoom(); // 禁用双击缩放
        // map.setKeyboardEnabled(false); // 禁用键盘操作
      },
    /** 加载午休配置列表 */
    loadRestConfigs() {
        listRestConfig({ status: '0' }).then(res => {
          this.restConfigOptions = res.rows || []
        })
        getDefaultRestConfig().then(res => {
           this.currentConfig = res.data
        })
    },
    /** 查询分析数据 */
    getList() {
      this.loading = true
      // 组装日期参数
      if (this.dateRange && this.dateRange.length === 2) {
        this.queryParams.startDate = this.dateRange[0]
        this.queryParams.endDate = this.dateRange[1]
      } else {
        this.queryParams.startDate = null
        this.queryParams.endDate = null
      }
      // 更新当前选中的配置
      if (this.queryParams.restConfigId) {
        const cfg = this.restConfigOptions.find(c => c.id === this.queryParams.restConfigId)
        if (cfg) this.currentConfig = cfg
      } else {
        getDefaultRestConfig().then(res => { this.currentConfig = res.data })
      }
      listWorkAnalysis(this.queryParams).then(res => {
        res.data.find(a=>{
          a.stopDurationStr = this.formatSeconds(a.stopDuration)
        })
         this.analysisList = res.data || []
        this.loading = false
      }).catch(() => { this.loading = false })
    },
    /** 搜索 */
    handleQuery() {
      this.getList()
    },
    /** 重置 */
    resetQuery() {
      const today = this.formatDate(new Date())
      this.dateRange = [today, today]
      this.queryParams = {
        imei: null,
        deviceName: null,
        fenceName: null,
        startDate: null,
        endDate: null,
        taskId: null,
        restConfigId: null
      }
      this.handleQuery()
    },
    /** 查看详情 */
    async handleDetail(row) {
      // 转换坐标成BD09
      this.center = { lng: this.path[0].lng, lat: this.path[0].lat }
        // let conList = await this.batchConvert(this.path,BaiduMap)
        // this.path = conList
        // this.polylinePath = conList
      this.detailRow = { ...row }
      this.detailOpen = true
    },
    /** 排序 */
    handleSortChange({ prop, order }) {
      // 前端排序
      if (!order) {
        this.analysisList = [...this.analysisList]
        return
      }
      const list = [...this.analysisList]
      list.sort((a, b) => {
        const av = a[prop] || 0
        const bv = b[prop] || 0
        return order === 'ascending' ? av - bv : bv - av
      })
      this.analysisList = list
    },
    /** 导出 */
    handleExport() {
      this.download('/effi/workAnalysis/export', { ...this.queryParams }, `work_analysis_${new Date().getTime()}.xlsx`)
    },
    formatDate(date) {
      const y = date.getFullYear()
      const m = String(date.getMonth() + 1).padStart(2, '0')
      const d = String(date.getDate()).padStart(2, '0')
      return `${y}-${m}-${d}`
    },
    formatSeconds(seconds){
      const hours = Math.floor(seconds / 3600);
      const minutes = Math.floor((seconds % 3600) / 60);
      const remainingSeconds = seconds % 60;
      return `${String(hours).padStart(2, '0')}:${String(minutes).padStart(2, '0')}:${String(remainingSeconds).padStart(2, '0')}`;
    }
  }
}
</script>

<style scoped>
  .map-container {
    height: 80vh; /* 根据页面布局调整高度 */
    width: 100%;
  }
.count-badge {
  display: inline-block;
  padding: 2px 8px;
  border-radius: 10px;
  font-size: 13px;
  font-weight: bold;
}
.count-badge.enter { background: #f0f9eb; color: #67c23a; }
.count-badge.exit  { background: #fef0f0; color: #f56c6c; }

.duration-text {
  font-weight: bold;
  font-family: monospace;
}
.duration-text.work { color: #409EFF; }
.duration-text.stop { color: #67C23A; }

.detail-desc { margin-bottom: 16px; }
.stat-tips p {
  margin: 6px 0;
  font-size: 13px;
  color: #606266;
  line-height: 1.8;
}
</style>
