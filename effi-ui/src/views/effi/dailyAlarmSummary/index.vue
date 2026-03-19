<template>
  <div class="app-container">
    <!-- 筛选区 -->
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="80px">
      <el-form-item label="员工姓名" prop="nickName">
        <el-input
          v-model="queryParams.nickName"
          placeholder="请输入员工姓名"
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
        <el-select v-model="queryParams.restConfigId" clearable placeholder="请选择配置（默认）" style="width:200px">
          <el-option
            v-for="item in restConfigOptions"
            :key="item.id"
            :label="item.configName"
            :value="item.id"
          >
            <span>{{ item.configName }}</span>
            <span style="color:#999;font-size:12px;margin-left:8px;">
              {{ item.workStart }}~{{ item.workEnd }} | 午休：{{ item.restStart }}~{{ item.restEnd }}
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
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <!-- 配置说明 -->
    <el-alert
      v-if="currentConfig"
      :title="configDesc"
      type="info"
      :closable="false"
      style="margin-bottom:12px;"
      show-icon
    />

    <!-- 数据表格 -->
    <el-table
      v-loading="loading"
      :data="summaryList"
      stripe
      border
      :row-class-name="rowClassName"
    >
      <el-table-column label="统计日期" align="center" prop="statDate" width="110" />
      <el-table-column label="员工姓名" align="center" prop="nickName" min-width="100">
        <template slot-scope="scope">
          <span style="font-weight:bold;">{{ scope.row.nickName }}</span>
        </template>
      </el-table-column>
      <el-table-column label="任务名称" align="center" prop="taskName" min-width="130" show-overflow-tooltip />
      <el-table-column label="子任务/工种" align="center" prop="jobName" min-width="120">
        <template slot-scope="scope">
          <el-tag type="primary" size="small">{{ scope.row.jobName || '—' }}</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="进入围栏" align="center" prop="enterCount" width="90">
        <template slot-scope="scope">
          <span class="count-badge enter">{{ scope.row.enterCount || 0 }}</span>
        </template>
      </el-table-column>
      <el-table-column label="离开围栏" align="center" prop="exitCount" width="90">
        <template slot-scope="scope">
          <span class="count-badge exit">{{ scope.row.exitCount || 0 }}</span>
        </template>
      </el-table-column>
      <el-table-column label="停留告警" align="center" prop="stayCount" width="90">
        <template slot-scope="scope">
          <span class="count-badge stay">{{ scope.row.stayCount || 0 }}</span>
        </template>
      </el-table-column>
      <el-table-column label="停留总时长" align="center" prop="stayDurationStr" width="110">
        <template slot-scope="scope">
          <span class="duration-text">{{ scope.row.stayDurationStr || '00:00:00' }}</span>
        </template>
      </el-table-column>
    </el-table>

    <!-- 统计汇总行 -->
    <div v-if="summaryList.length > 0" class="summary-footer">
      <span>共 {{ summaryList.length }} 条记录</span>
      <span style="margin-left:20px;">
        进入围栏合计：<b class="enter-text">{{ totalEnter }}</b> 次
      </span>
      <span style="margin-left:20px;">
        离开围栏合计：<b class="exit-text">{{ totalExit }}</b> 次
      </span>
      <span style="margin-left:20px;">
        停留告警合计：<b class="stay-text">{{ totalStay }}</b> 次
      </span>
      <span style="margin-left:20px;">
        停留时长合计：<b class="duration-text">{{ totalDuration }}</b>
      </span>
    </div>
  </div>
</template>

<script>
import { listDailyAlarm } from '@/api/effi/dailyAlarm'
import { listRestConfig, getDefaultRestConfig } from '@/api/effi/restConfig'

export default {
  name: 'DailyAlarmSummary',
  data() {
    return {
      loading: false,
      showSearch: true,
      summaryList: [],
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
            text: '近7天',
            onClick(picker) {
              const end = new Date()
              const start = new Date()
              start.setDate(start.getDate() - 6)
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
        nickName: null,
        taskId: null,
        startDate: null,
        endDate: null,
        restConfigId: null
      }
    }
  },
  computed: {
    configDesc() {
      if (!this.currentConfig) return ''
      return `当前配置：【${this.currentConfig.configName}】上班 ${this.currentConfig.workStart}~${this.currentConfig.workEnd}，午休排除 ${this.currentConfig.restStart}~${this.currentConfig.restEnd}`
    },
    totalEnter() {
      return this.summaryList.reduce((s, r) => s + (r.enterCount || 0), 0)
    },
    totalExit() {
      return this.summaryList.reduce((s, r) => s + (r.exitCount || 0), 0)
    },
    totalStay() {
      return this.summaryList.reduce((s, r) => s + (r.stayCount || 0), 0)
    },
    totalDuration() {
      const secs = this.summaryList.reduce((s, r) => s + (r.stayDuration || 0), 0)
      return this.formatSeconds(secs)
    }
  },
  created() {
    this.loadRestConfigs()
    const today = this.formatDate(new Date())
    const week = this.formatDate(new Date(Date.now() - 6 * 86400000))
    this.dateRange = [week, today]
    this.handleQuery()
  },
  methods: {
    loadRestConfigs() {
      listRestConfig({ status: '0' }).then(res => {
        this.restConfigOptions = res.rows || []
      })
      getDefaultRestConfig().then(res => {
        this.currentConfig = res.data
      })
    },
    getList() {
      this.loading = true
      if (this.dateRange && this.dateRange.length === 2) {
        this.queryParams.startDate = this.dateRange[0]
        this.queryParams.endDate = this.dateRange[1]
      } else {
        this.queryParams.startDate = null
        this.queryParams.endDate = null
      }
      if (this.queryParams.restConfigId) {
        const cfg = this.restConfigOptions.find(c => c.id === this.queryParams.restConfigId)
        if (cfg) this.currentConfig = cfg
      } else {
        getDefaultRestConfig().then(res => { this.currentConfig = res.data })
      }
      listDailyAlarm(this.queryParams).then(res => {
        this.summaryList = res.data || []
        this.loading = false
      }).catch(() => { this.loading = false })
    },
    handleQuery() {
      this.getList()
    },
    resetQuery() {
      const today = this.formatDate(new Date())
      const week = this.formatDate(new Date(Date.now() - 6 * 86400000))
      this.dateRange = [week, today]
      this.queryParams = {
        nickName: null,
        taskId: null,
        startDate: null,
        endDate: null,
        restConfigId: null
      }
      this.handleQuery()
    },
    /** 相同日期+员工的行显示统一背景色辅助阅读 */
    rowClassName({ row, rowIndex }) {
      const prev = this.summaryList[rowIndex - 1]
      if (!prev) return ''
      if (prev.statDate === row.statDate && prev.nickName === row.nickName) {
        return 'same-person-row'
      }
      return ''
    },
    formatDate(date) {
      const y = date.getFullYear()
      const m = String(date.getMonth() + 1).padStart(2, '0')
      const d = String(date.getDate()).padStart(2, '0')
      return `${y}-${m}-${d}`
    },
    formatSeconds(secs) {
      if (!secs || secs <= 0) return '00:00:00'
      const h = Math.floor(secs / 3600)
      const m = Math.floor((secs % 3600) / 60)
      const s = secs % 60
      return `${String(h).padStart(2,'0')}:${String(m).padStart(2,'0')}:${String(s).padStart(2,'0')}`
    }
  }
}
</script>

<style scoped>
.count-badge {
  display: inline-block;
  padding: 2px 10px;
  border-radius: 10px;
  font-size: 13px;
  font-weight: bold;
}
.count-badge.enter { background: #f0f9eb; color: #67c23a; }
.count-badge.exit  { background: #fef0f0; color: #f56c6c; }
.count-badge.stay  { background: #fdf6ec; color: #e6a23c; }

.duration-text { font-weight: bold; font-family: monospace; color: #409EFF; }
.enter-text    { color: #67c23a; }
.exit-text     { color: #f56c6c; }
.stay-text     { color: #e6a23c; }

.summary-footer {
  margin-top: 12px;
  padding: 10px 16px;
  background: #f5f7fa;
  border-radius: 4px;
  font-size: 13px;
  color: #606266;
}

/* 同一员工同一天的后续行 */
::v-deep .same-person-row {
  background-color: #fafafa !important;
}
</style>
