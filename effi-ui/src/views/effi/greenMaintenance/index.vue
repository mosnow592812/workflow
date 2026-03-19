<template>
  <div class="app-container">
    <!-- 搜索栏 -->
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" label-width="80px">
      <el-form-item label="工作区域" prop="spaceId">
        <el-select
          v-model="queryParams.spaceId"
          placeholder="请选择工作区域"
          clearable
          filterable
          style="width:200px"
        >
          <el-option
            v-for="item in spaceOptions"
            :key="item.value"
            :label="item.label"
            :value="item.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="开始月份" prop="startMonth">
        <el-date-picker
          v-model="queryParams.startMonth"
          type="month"
          value-format="yyyy-MM"
          placeholder="选择月份"
          style="width:140px"
          :picker-options="startMonthOptions"
          @change="onStartMonthChange"
        />
      </el-form-item>
      <el-form-item label="结束月份" prop="endMonth">
        <el-date-picker
          v-model="queryParams.endMonth"
          type="month"
          value-format="yyyy-MM"
          placeholder="选择月份"
          style="width:140px"
          :picker-options="endMonthOptions"
        />
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <!-- 提示 -->
    <el-alert
      title="显示各工作区域不同工种每月工作次数，最长可查询12个月。"
      type="info"
      :closable="false"
      show-icon
      style="margin-bottom:12px;"
    />

    <!-- 汇总表格 -->
    <div v-loading="loading">
      <template v-if="tableData.length > 0 && months.length > 0">
        <el-table
          :data="tableData"
          border
          style="width:100%"
          :span-method="mergeMethod"
        >
          <el-table-column label="工作区域" prop="spaceTitle" align="center" min-width="120" fixed="left" />
          <el-table-column label="工种" prop="jobTitle" align="center" min-width="100" fixed="left">
            <template slot-scope="scope">
              <el-tag type="primary" size="small">{{ scope.row.jobTitle }}</el-tag>
            </template>
          </el-table-column>
          <el-table-column
            v-for="m in months"
            :key="m"
            :label="m"
            align="center"
            min-width="90"
          >
            <template slot-scope="scope">
              <span v-if="scope.row[m] > 0" style="font-size:13px;color:#409EFF;font-weight:bold;">{{ scope.row[m] }}</span>
              <span v-else style="color:#bbb;">0</span>
            </template>
          </el-table-column>
          <el-table-column label="操作" align="center" width="80" fixed="right">
            <template slot-scope="scope">
              <el-button
                size="mini"
                type="text"
                icon="el-icon-date"
                @click="handleDetail(scope.row)"
              >详情</el-button>
            </template>
          </el-table-column>
        </el-table>
      </template>
      <el-empty v-else-if="!loading" description="暂无数据" />
    </div>

    <!-- 详情对话框（日历） -->
    <el-dialog
      :title="`${detailTitle} - 养护日历`"
      :visible.sync="detailVisible"
      width="900px"
      append-to-body
      top="5vh"
    >
      <div style="margin-bottom:12px;display:flex;align-items:center;gap:12px;">
        <el-date-picker
          v-model="detailMonth"
          type="month"
          value-format="yyyy-MM"
          placeholder="选择月份"
          size="small"
          style="width:140px"
          @change="loadDailyDetail"
        />
        <span style="color:#666;font-size:13px;">点击切换月份查看日历</span>
      </div>
      <green-maintenance-calendar
        v-if="detailVisible"
        :year-month="detailMonth"
        :daily-data="dailyData"
        :loading="dailyLoading"
      />
    </el-dialog>
  </div>
</template>

<script>
import { getGreenMaintenanceSummary, getGreenMaintenanceDaily } from '@/api/effi/greenMaintenance'
import { listSpace } from '@/api/effi/space'
import GreenMaintenanceCalendar from './components/GreenMaintenanceCalendar'

export default {
  name: 'GreenMaintenance',
  components: { GreenMaintenanceCalendar },
  data() {
    const now = new Date()
    const currYear = now.getFullYear()
    const currMonth = String(now.getMonth() + 1).padStart(2, '0')
    return {
      loading: false,
      tableData: [],
      months: [],
      spaceOptions: [],
      // 合并单元格映射：{ rowIndex: [rowspan, colspan] }
      spaceMergeMap: {},   // 工作区域列
      jobMergeMap: {},     // 工种列
      queryParams: {
        spaceId: '',
        startMonth: `${currYear}-01`,
        endMonth: `${currYear}-${currMonth}`
      },
      // 详情弹窗
      detailVisible: false,
      detailTitle: '',
      detailMonth: '',
      detailSpaceId: '',
      dailyData: [],
      dailyLoading: false
    }
  },
  computed: {
    startMonthOptions() {
      return {
        disabledDate: (time) => {
          if (this.queryParams.endMonth) {
            const end = new Date(this.queryParams.endMonth + '-01')
            return time > end
          }
          return false
        }
      }
    },
    endMonthOptions() {
      return {
        disabledDate: (time) => {
          if (!this.queryParams.startMonth) return false
          const start = new Date(this.queryParams.startMonth + '-01')
          const maxEnd = new Date(start)
          maxEnd.setMonth(maxEnd.getMonth() + 11)
          return time < start || time > maxEnd
        }
      }
    }
  },
  created() {
    this.loadSpaceOptions()
    this.getList()
  },
  methods: {
    async loadSpaceOptions() {
      try {
        const res = await listSpace({ pageSize: 500 })
        if (res.code === 200) {
          this.spaceOptions = (res.rows || []).map(item => ({
            value: String(item.id),
            label: item.title
          }))
        }
      } catch (e) {
        // ignore
      }
    },

    async getList() {
      this.loading = true
      try {
        const res = await getGreenMaintenanceSummary({
          startMonth: this.queryParams.startMonth,
          endMonth: this.queryParams.endMonth,
          spaceId: this.queryParams.spaceId || undefined
        })
        if (res.code === 200) {
          const rows = res.rows || []
          if (rows.length > 0) {
            this.months = rows[0]._months || []
            const real = rows.filter(r => !r._empty)
            this.tableData = real
            this.$nextTick(() => this.calcMerge())
          } else {
            this.months = []
            this.tableData = []
            this.spaceMergeMap = {}
            this.jobMergeMap = {}
          }
        }
      } finally {
        this.loading = false
      }
    },

    /** 预计算合并映射 */
    calcMerge() {
      const data = this.tableData
      const spaceMap = {}
      const jobMap = {}

      // --- 工作区域列合并（按 spaceId 连续相同行） ---
      let i = 0
      while (i < data.length) {
        const curSpaceId = data[i].spaceId
        let count = 1
        while (i + count < data.length && data[i + count].spaceId === curSpaceId) {
          count++
        }
        spaceMap[i] = count   // 起始行：显示 rowspan=count
        for (let k = 1; k < count; k++) {
          spaceMap[i + k] = 0 // 被合并行：隐藏
        }
        i += count
      }

      // --- 工种列合并（同一 spaceId 内，jobTitle 连续相同行） ---
      i = 0
      while (i < data.length) {
        const curSpaceId = data[i].spaceId
        const curJob = data[i].jobTitle
        let count = 1
        while (
          i + count < data.length &&
          data[i + count].spaceId === curSpaceId &&
          data[i + count].jobTitle === curJob
        ) {
          count++
        }
        jobMap[i] = count
        for (let k = 1; k < count; k++) {
          jobMap[i + k] = 0
        }
        i += count
      }

      this.spaceMergeMap = spaceMap
      this.jobMergeMap = jobMap
    },

    /** el-table span-method */
    mergeMethod({ row, column, rowIndex, columnIndex }) {
      // 第0列：工作区域
      if (columnIndex === 0) {
        const span = this.spaceMergeMap[rowIndex]
        if (span === undefined) return [1, 1]
        if (span === 0) return [0, 0]
        return [span, 1]
      }
      // 第1列：工种
      if (columnIndex === 1) {
        const span = this.jobMergeMap[rowIndex]
        if (span === undefined) return [1, 1]
        if (span === 0) return [0, 0]
        return [span, 1]
      }
      return [1, 1]
    },

    handleQuery() {
      if (!this.queryParams.startMonth || !this.queryParams.endMonth) {
        this.$message.warning('请选择开始和结束月份')
        return
      }
      this.getList()
    },

    resetQuery() {
      const now = new Date()
      const currYear = now.getFullYear()
      const currMonth = String(now.getMonth() + 1).padStart(2, '0')
      this.queryParams = {
        spaceId: '',
        startMonth: `${currYear}-01`,
        endMonth: `${currYear}-${currMonth}`
      }
      this.getList()
    },

    onStartMonthChange(val) {
      if (val && this.queryParams.endMonth) {
        const s = new Date(val + '-01')
        const e = new Date(this.queryParams.endMonth + '-01')
        const diffMonths = (e.getFullYear() - s.getFullYear()) * 12 + (e.getMonth() - s.getMonth())
        if (diffMonths > 11) {
          const newEnd = new Date(s)
          newEnd.setMonth(newEnd.getMonth() + 11)
          const y = newEnd.getFullYear()
          const m = String(newEnd.getMonth() + 1).padStart(2, '0')
          this.queryParams.endMonth = `${y}-${m}`
        }
      }
    },

    handleDetail(row) {
      this.detailSpaceId = String(row.spaceId)
      this.detailTitle = row.spaceTitle
      this.detailMonth = this.months[this.months.length - 1] || this.queryParams.endMonth
      this.detailVisible = true
      this.loadDailyDetail()
    },

    async loadDailyDetail() {
      if (!this.detailSpaceId || !this.detailMonth) return
      this.dailyLoading = true
      try {
        const res = await getGreenMaintenanceDaily({
          spaceId: this.detailSpaceId,
          yearMonth: this.detailMonth
        })
        if (res.code === 200) {
          this.dailyData = res.data || []
        }
      } finally {
        this.dailyLoading = false
      }
    }
  }
}
</script>

<style scoped>
/* 合并单元格后保持边框对齐 */
.el-table .cell {
  word-break: break-all;
}
</style>
