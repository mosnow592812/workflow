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
          @change="onDateRangeChange"
        />
        <span style="margin-left:6px;font-size:12px;color:#909399;">最长7天</span>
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

    <!-- 数据表格：员工合并、区域合并、工种分行 -->
    <el-table
      v-loading="loading"
      :data="tableRows"
      border
      :span-method="mergeMethod"
    >
      <el-table-column label="编号" type="index" align="center" width="50" />
      <el-table-column label="员工姓名" align="center" prop="deviceName" min-width="100" />
      <el-table-column label="统计日期" align="center" prop="statDate" width="110" />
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
      <!-- <el-table-column label="工作时长" align="center" prop="workDurationStr" width="110">
        <template slot-scope="scope">
          <span class="duration-text work">{{ scope.row.workDurationStr || '00:00:00' }}</span>
        </template>
      </el-table-column>
      <el-table-column label="停留时长" align="center" prop="stopDurationStr" width="110">
        <template slot-scope="scope">
          <span class="duration-text stop">{{ scope.row.stopDurationStr || '00:00:00' }}</span>
        </template>
      </el-table-column> -->
      <el-table-column label="操作" align="center" width="80" fixed="right">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-map-location"
            @click="handleDetail(scope.row)"
          >轨迹</el-button>
        </template>
      </el-table-column>
    </el-table>

    <!-- 详情/轨迹弹窗 -->
    <el-dialog
      :title="`${detailRow.deviceName || ''} — ${detailRow.statDate || ''} 轨迹回放`"
      :visible.sync="detailOpen"
      width="900px"
      append-to-body
      :before-close="handleDialogClose"
    >
      <!-- 基本信息 -->
      <el-descriptions :column="3" border size="small" style="margin-bottom:12px;">
        <el-descriptions-item label="员工姓名">{{ detailRow.deviceName }}</el-descriptions-item>
        <el-descriptions-item label="统计日期">{{ detailRow.statDate }}</el-descriptions-item>
        <el-descriptions-item label="工作区域">{{ detailRow.fenceName }}</el-descriptions-item>
        <el-descriptions-item label="当前工种">{{ detailRow.jobTitle }}</el-descriptions-item>
        <el-descriptions-item label="工作时长">
          <span class="duration-text work">{{ detailRow.workDurationStr }}</span>
        </el-descriptions-item>
        <el-descriptions-item label="停留时长">
          <span class="duration-text stop">{{ detailRow.stopDurationStr }}</span>
        </el-descriptions-item>
      </el-descriptions>

      <!-- 轨迹控制栏 -->
      <div class="track-controls">
        <el-button
          size="small"
          type="primary"
          icon="el-icon-video-play"
          :disabled="trackLoading || trackPath.length === 0"
          @click="startTrack"
        >播放</el-button>
        <el-button
          size="small"
          icon="el-icon-video-pause"
          :disabled="trackLoading || trackPath.length === 0"
          @click="pauseTrack"
        >暂停</el-button>
        <el-button
          size="small"
          icon="el-icon-refresh-left"
          :disabled="trackLoading || trackPath.length === 0"
          @click="stopTrack"
        >停止</el-button>
        <span v-show="false" style="margin-left:16px;font-size:13px;color:#606266;">播放速度：</span>
        <el-slider v-show="false"
          v-model="trackSpeed"
          :min="50"
          :max="1000"
          :step="50"
          style="width:160px;display:inline-block;margin:0 12px;"
          :format-tooltip="v => v + ' km/h'"
        />
        <span style="font-size:12px;color:#909399;">轨迹点：{{ trackPath.length }}</span>
        <el-tag v-if="trackLoading" size="small" type="warning" style="margin-left:8px;">加载中...</el-tag>
        <el-tag v-if="!trackLoading && trackPath.length === 0 && detailOpen" size="small" type="info" style="margin-left:8px;">暂无轨迹数据</el-tag>
      </div>

      <!-- 百度地图容器（原生 JS 控制，不用组件 ref 调用方法） -->
      <div id="trackMapContainer" class="map-container"></div>

      <div slot="footer">
        <el-button @click="handleDialogClose">关 闭</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listWorkAnalysis, getTrackByImeiDate } from '@/api/effi/workAnalysis'
import { listRestConfig, getDefaultRestConfig } from '@/api/effi/restConfig'

// GPS(WGS84) → BD09 坐标转换（纯算法，无需网络请求）
const PI = Math.PI
const X_PI = PI * 3000.0 / 180.0

function wgs84ToGcj02(lng, lat) {
  const a = 6378245.0
  const ee = 0.00669342162296594323
  let dLat = transformLat(lng - 105.0, lat - 35.0)
  let dLng = transformLng(lng - 105.0, lat - 35.0)
  const radLat = (lat / 180.0) * PI
  let magic = Math.sin(radLat)
  magic = 1 - ee * magic * magic
  const sqrtMagic = Math.sqrt(magic)
  dLat = (dLat * 180.0) / ((a * (1 - ee)) / (magic * sqrtMagic) * PI)
  dLng = (dLng * 180.0) / (a / sqrtMagic * Math.cos(radLat) * PI)
  return { lng: lng + dLng, lat: lat + dLat }
}

function gcj02ToBd09(lng, lat) {
  const z = Math.sqrt(lng * lng + lat * lat) + 0.00002 * Math.sin(lat * X_PI)
  const theta = Math.atan2(lat, lng) + 0.000003 * Math.cos(lng * X_PI)
  return { lng: z * Math.cos(theta) + 0.0065, lat: z * Math.sin(theta) + 0.006 }
}

function wgs84ToBd09(lng, lat) {
  const gcj = wgs84ToGcj02(lng, lat)
  return gcj02ToBd09(gcj.lng, gcj.lat)
}

function transformLat(x, y) {
  let ret = -100.0 + 2.0 * x + 3.0 * y + 0.2 * y * y + 0.1 * x * y + 0.2 * Math.sqrt(Math.abs(x))
  ret += (20.0 * Math.sin(6.0 * x * PI) + 20.0 * Math.sin(2.0 * x * PI)) * 2.0 / 3.0
  ret += (20.0 * Math.sin(y * PI) + 40.0 * Math.sin(y / 3.0 * PI)) * 2.0 / 3.0
  ret += (160.0 * Math.sin(y / 12.0 * PI) + 320 * Math.sin(y * PI / 30.0)) * 2.0 / 3.0
  return ret
}

function transformLng(x, y) {
  let ret = 300.0 + x + 2.0 * y + 0.1 * x * x + 0.1 * x * y + 0.1 * Math.sqrt(Math.abs(x))
  ret += (20.0 * Math.sin(6.0 * x * PI) + 20.0 * Math.sin(2.0 * x * PI)) * 2.0 / 3.0
  ret += (20.0 * Math.sin(x * PI) + 40.0 * Math.sin(x / 3.0 * PI)) * 2.0 / 3.0
  ret += (150.0 * Math.sin(x / 12.0 * PI) + 300.0 * Math.sin(x / 30.0 * PI)) * 2.0 / 3.0
  return ret
}

export default {
  name: 'WorkAnalysis',
  components: {},
  data() {
    return {
      loading: false,
      showSearch: true,
      analysisList: [],       // 原始接口数据
      tableRows: [],          // 展开为行（合并单元格用）
      mergeMap: {},           // 合并映射 { rowIndex: { col: [rowspan, colspan] } }
      restConfigOptions: [],
      currentConfig: null,
      dateRange: [],
      pickerOptions: {
        // 限制：结束日期不超过开始日期+6天
        onPick: ({ maxDate, minDate }) => {
          this._pickerMinDate = minDate ? minDate.getTime() : null
          if (maxDate) this._pickerMinDate = null  // 已选完，重置
        },
        disabledDate: (time) => {
          if (this._pickerMinDate) {
            const max = this._pickerMinDate + 6 * 24 * 3600 * 1000
            return time.getTime() < this._pickerMinDate || time.getTime() > max
          }
          return false
        },
        shortcuts: [
          { text: '今天', onClick(p) { const n = new Date(); p.$emit('pick', [n, n]) } },
          { text: '昨天', onClick(p) { const d = new Date(); d.setDate(d.getDate() - 1); p.$emit('pick', [d, d]) } },
          { text: '近3天', onClick(p) { const e = new Date(); const s = new Date(); s.setDate(s.getDate() - 2); p.$emit('pick', [s, e]) } },
          { text: '近7天', onClick(p) { const e = new Date(); const s = new Date(); s.setDate(s.getDate() - 6); p.$emit('pick', [s, e]) } }
        ]
      },
      queryParams: {
        deviceName: null,
        fenceName: null,
        startDate: null,
        endDate: null,
        taskId: null,
        restConfigId: null
      },
      // 详情弹窗
      detailOpen: false,
      detailRow: {},
      trackLoading: false,
      trackPath: [],          // BD09坐标点 [{lng, lat}]
      trackSpeed: 300,
      lushuPlaying: false
    }
  },
  computed: {
    currentConfigDesc() {
      if (!this.currentConfig) return ''
      return `当前时间配置：【${this.currentConfig.configName}】上班 ${this.currentConfig.workStart}~${this.currentConfig.workEnd}，午休排除 ${this.currentConfig.restStart}~${this.currentConfig.restEnd}`
    }
  },
  watch: {
    trackSpeed(val) {
      if (this._lushu) {
        this._lushu.setSpeed(val)
      }
    }
  },
  created() {
    this.loadRestConfigs()
    const today = this.formatDate(new Date())
    this.dateRange = [today, today]
    this.handleQuery()
  },
  methods: {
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
      listWorkAnalysis(this.queryParams).then(res => {
        const data = res.data || []
        data.forEach(a => {
          a.stopDurationStr = this.formatSeconds(a.stopDuration)
        })
        this.analysisList = data
        this.buildTableRows()
        this.loading = false
      }).catch(() => { this.loading = false })
    },

    /**
     * 将原始数据展开为表格行，并计算合并信息。
     * 分组逻辑：先按 (deviceName, statDate) 分组（员工+日期），
     * 再在组内按 (fenceName) 分组（区域），每个工种单独一行。
     *
     * 合并列：
     *   col 0 (编号)      - 随员工+日期合并
     *   col 1 (员工姓名)  - 随员工+日期合并
     *   col 2 (统计日期)  - 随员工+日期合并
     *   col 3 (工作区域)  - 随区域合并
     *   col 4~8           - 各自独占一行（工种不同）
     *   col 9 (操作)      - 各自独占一行
     */
    buildTableRows() {
      const rows = []

      // 按 (deviceName, statDate) 分组
      const groupMap = new Map()
      this.analysisList.forEach(item => {
        const key = `${item.deviceName}__${item.statDate}`
        if (!groupMap.has(key)) groupMap.set(key, [])
        groupMap.get(key).push(item)
      })

      groupMap.forEach(items => {
        // 在员工+日期组内按 fenceName 分组
        const fenceMap = new Map()
        items.forEach(item => {
          const fk = item.fenceName || ''
          if (!fenceMap.has(fk)) fenceMap.set(fk, [])
          fenceMap.get(fk).push(item)
        })

        const groupStart = rows.length
        const groupRowCount = items.length  // 员工合并跨度

        fenceMap.forEach(fenceItems => {
          const fenceStart = rows.length
          const fenceRowCount = fenceItems.length // 区域合并跨度
          fenceItems.forEach(item => {
            rows.push({ ...item })
          })
          // 记录区域合并信息（col 3）
          for (let i = fenceStart; i < fenceStart + fenceRowCount; i++) {
            if (!rows[i]._merge) rows[i]._merge = {}
            if (i === fenceStart) {
              rows[i]._merge[3] = [fenceRowCount, 1]
            } else {
              rows[i]._merge[3] = [0, 0]
            }
          }
        })

        // 记录员工+日期合并信息（col 0, 1, 2）
        for (let i = groupStart; i < groupStart + groupRowCount; i++) {
          if (!rows[i]._merge) rows[i]._merge = {}
          if (i === groupStart) {
            rows[i]._merge[0] = [groupRowCount, 1]
            rows[i]._merge[1] = [groupRowCount, 1]
            rows[i]._merge[2] = [groupRowCount, 1]
          } else {
            rows[i]._merge[0] = [0, 0]
            rows[i]._merge[1] = [0, 0]
            rows[i]._merge[2] = [0, 0]
          }
        }
      })

      this.tableRows = rows
    },

    /** el-table span-method */
    mergeMethod({ row, column, rowIndex, columnIndex }) {
      if (row._merge && row._merge[columnIndex] !== undefined) {
        return row._merge[columnIndex]
      }
      return [1, 1]
    },

    /** 搜索 */
    handleQuery() {
      if (this.dateRange && this.dateRange.length === 2) {
        const start = new Date(this.dateRange[0])
        const end = new Date(this.dateRange[1])
        const dayDiff = Math.round((end - start) / (1000 * 60 * 60 * 24))
        if (dayDiff > 6) {
          this.$message.warning('查询时间范围最长不超过7天')
          return
        }
      }
      this.getList()
    },

    /** 日期范围变化时自动校正超7天的结束日期 */
    onDateRangeChange(val) {
      if (!val || val.length !== 2) return
      const start = new Date(val[0])
      const end = new Date(val[1])
      const dayDiff = Math.round((end - start) / (1000 * 60 * 60 * 24))
      if (dayDiff > 6) {
        const newEnd = new Date(start)
        newEnd.setDate(newEnd.getDate() + 6)
        this.dateRange = [val[0], this.formatDate(newEnd)]
        this.$message.warning('日期范围已自动调整为7天')
      }
    },
    /** 重置 */
    resetQuery() {
      const today = this.formatDate(new Date())
      this.dateRange = [today, today]
      this.queryParams = {
        deviceName: null,
        fenceName: null,
        startDate: null,
        endDate: null,
        taskId: null,
        restConfigId: null
      }
      this.handleQuery()
    },

    /** 查看轨迹详情 */
    async handleDetail(row) {
      this.detailRow = { ...row }
      this.trackPath = []
      this.lushuPlaying = false
      this.detailOpen = true
      // 先销毁旧地图实例
      this._destroyMap()
      // 加载轨迹
      if (!row.imei) {
        this.$message.warning('该记录无设备IMEI，无法加载轨迹')
        // 等 DOM 渲染后初始化空地图
        this.$nextTick(() => this._initMap([]))
        return
      }
      this.trackLoading = true
      try {
        const res = await getTrackByImeiDate(row.imei, row.statDate)
        const points = res.data || []
        if (points.length === 0) {
          this.$message.info('该日期暂无轨迹数据')
          this.trackLoading = false
          this.$nextTick(() => this._initMap([]))
          return
        }
        // GPS(WGS84) → BD09
        const bdPoints = points
          .filter(p => p.longitude && p.latitude)
          .map(p => {
            const bd = wgs84ToBd09(parseFloat(p.longitude), parseFloat(p.latitude))
            return { lng: bd.lng, lat: bd.lat }
          })
        this.trackPath = bdPoints
      } catch (e) {
        this.$message.error('轨迹数据加载失败')
      }
      this.trackLoading = false
      // DOM 渲染后初始化地图
      this.$nextTick(() => this._initMap(this.trackPath))
    },

    /** 初始化原生百度地图 + 路书 */
    _initMap(points) {
      const BMap = window.BMapGL
      if (!BMap) {
        this.$message.error('百度地图 SDK 未加载')
        return
      }
      const container = document.getElementById('trackMapContainer')
      if (!container) return

      // 创建地图实例
      const map = new BMapGL.Map(container)
      this._bmap = map

      const center = points.length > 0
        ? new BMapGL.Point(points[0].lng, points[0].lat)
        : new BMapGL.Point(116.40, 39.99)
      map.centerAndZoom(center, 16)
      map.enableScrollWheelZoom(true)
      map.addControl(new BMapGL.NavigationControl())
      map.addControl(new BMapGL.ScaleControl())

      if (points.length === 0) return

      // 绘制轨迹线
      const bPoints = points.map(p => new BMapGL.Point(p.lng, p.lat))
      const polyline = new BMapGL.Polyline(bPoints, {
        strokeColor: '#3880ff',
        strokeWeight: 3,
        strokeOpacity: 0.8
      })
      map.addOverlay(polyline)

      // 起点标记
      const startMarker = new BMapGL.Marker(bPoints[0])
      const startLabel = new BMapGL.Label('起点', { offset: new BMapGL.Size(10, -20) })
      startLabel.setStyle({ color: '#67C23A', fontWeight: 'bold', border: 'none', background: 'transparent' })
      startMarker.setLabel(startLabel)
      map.addOverlay(startMarker)

      // 终点标记
      if (bPoints.length > 1) {
        const endMarker = new BMapGL.Marker(bPoints[bPoints.length - 1])
        const endLabel = new BMapGL.Label('终点', { offset: new BMapGL.Size(10, -20) })
        endLabel.setStyle({ color: '#F56C6C', fontWeight: 'bold', border: 'none', background: 'transparent' })
        endMarker.setLabel(endLabel)
        map.addOverlay(endMarker)
      }

      // 自适应视野
      map.setViewport(bPoints)

      // 初始化路书 LuShu
      this._initLushu(map, bPoints)
    },

    /** 初始化路书（依赖 LuShu 库） */
    _initLushu(map, bPoints) {
      console.log(window.BMapGLLib.LuShu.opts)
      const loadLushu = () => {
        if (typeof window.BMapGLLib.LuShu === 'undefined') {
          // 动态加载 LuShu 库
          const script = document.createElement('script')
          script.src = 'https://bj.bcebos.com/v1/mapopen/github/BMapGLLib/Lushu/src/Lushu.min.js'
          script.onload = () => this._createLushu(map, bPoints)
          script.onerror = () => this.$message.warning('路书库加载失败，轨迹播放不可用')
          document.head.appendChild(script)
        } else {
          this._createLushu(map, bPoints)
        }
      }
      loadLushu()
    },

    /** 创建路书实例 */
    _createLushu(map, bPoints) {
      console.log(window.BMapGL.Icon)
      const BMap = window.BMapGL
      this._lushu = new window.BMapGLLib.LuShu(map, bPoints, {
        defaultContent: '',
        autoView: true,
        icon: BMap.Icon(
          'http://api.map.baidu.com/library/LuShu/1.2/examples/car.png',
          window.BMapGL.Size(32, 32)
        ),
        speed: this.trackSpeed,
        enableRotation: true
      })
      console.log(this._lushu)
    },

    /** 销毁地图实例 */
    _destroyMap() {
      if (this._lushu) {
        try { this._lushu.stop() } catch (e) { /* ignore */ }
        this._lushu = null
      }
      if (this._bmap) {
        this._bmap.clearOverlays()
        this._bmap = null
      }
    },

    /** 地图初始化完成（保留接口兼容，实际不再使用） */
    handleMapReady({ map }) {
      this._baiduMap = map
    },

    /** 播放轨迹 */
    startTrack() {
      console.log(this._lushu)
      if (!this._lushu) {
        this.$message.warning('路书未初始化，请稍候')
        return
      }
      this._lushu.setSpeed(this.trackSpeed)
      this._lushu.start()
      this.lushuPlaying = true
    },

    /** 暂停轨迹 */
    pauseTrack() {
      if (!this._lushu) return
      this._lushu.pause()
      this.lushuPlaying = false
    },

    /** 停止轨迹 */
    stopTrack() {
      if (!this._lushu) return
      this._lushu.stop()
      this.lushuPlaying = false
    },

    /** 关闭弹窗 */
    handleDialogClose() {
      this._destroyMap()
      this.detailOpen = false
      this.trackPath = []
      this.lushuPlaying = false
    },

    formatDate(date) {
      const y = date.getFullYear()
      const m = String(date.getMonth() + 1).padStart(2, '0')
      const d = String(date.getDate()).padStart(2, '0')
      return `${y}-${m}-${d}`
    },

    formatSeconds(seconds) {
      if (!seconds) return '00:00:00'
      const h = Math.floor(seconds / 3600)
      const m = Math.floor((seconds % 3600) / 60)
      const s = seconds % 60
      return `${String(h).padStart(2, '0')}:${String(m).padStart(2, '0')}:${String(s).padStart(2, '0')}`
    }
  }
}
</script>

<style scoped>
.map-container {
  height: 420px;
  width: 100%;
  margin-top: 4px;
}

.track-controls {
  display: flex;
  align-items: center;
  margin-bottom: 10px;
  flex-wrap: wrap;
  gap: 4px;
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
</style>
