<template>
  <div class="gm-calendar" v-loading="loading">
    <!-- 星期标题行 -->
    <div class="gm-calendar__header">
      <div v-for="w in weekDays" :key="w" class="gm-calendar__weekday">{{ w }}</div>
    </div>
    <!-- 日历格子 -->
    <div class="gm-calendar__body">
      <!-- 前置空格（月份第一天的星期偏移） -->
      <div
        v-for="n in startOffset"
        :key="'pad-' + n"
        class="gm-calendar__cell gm-calendar__cell--empty"
      />
      <!-- 每一天 -->
      <div
        v-for="day in daysInMonth"
        :key="day"
        class="gm-calendar__cell"
        :class="{ 'gm-calendar__cell--today': isToday(day), 'gm-calendar__cell--has-data': getDayData(day).length > 0 }"
      >
        <div class="gm-calendar__date">{{ day }}</div>
        <div class="gm-calendar__events">
          <div
            v-for="(item, idx) in getDayData(day)"
            :key="idx"
            class="gm-calendar__event"
            :style="{ backgroundColor: getTypeColor(item.typeId) }"
          >
            <div class="gm-calendar__event-type">{{ item.jobTitle }}</div>
            <div class="gm-calendar__event-workers" v-if="item.deviceNames">
              <i class="el-icon-user" style="font-size:11px;"></i>
              {{ item.deviceNames }}
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- 图例 -->
    <div class="gm-calendar__legend" v-if="allTypes.length > 0">
      <span style="color:#666;font-size:12px;margin-right:8px;">工种：</span>
      <el-tag
        v-for="t in allTypes"
        :key="t.typeId"
        size="mini"
        :color="getTypeColor(t.typeId)"
        style="margin-right:6px;color:#fff;border:none;"
      >{{ t.jobTitle }}</el-tag>
    </div>

    <el-empty v-if="!loading && daysInMonth > 0 && filteredData.length === 0" description="本月暂无养护记录" :image-size="60" />
  </div>
</template>

<script>
const PALETTE = [
  '#409EFF', '#67C23A', '#E6A23C', '#F56C6C', '#909399',
  '#9B59B6', '#1ABC9C', '#E67E22', '#2ECC71', '#3498DB',
  '#E74C3C', '#16A085', '#8E44AD', '#F39C12', '#27AE60'
]

export default {
  name: 'GreenMaintenanceCalendar',
  props: {
    yearMonth: { type: String, default: '' },   // yyyy-MM
    dailyData: { type: Array, default: () => [] },
    loading: { type: Boolean, default: false }
  },
  data() {
    return {
      weekDays: ['日', '一', '二', '三', '四', '五', '六'],
      typeColorMap: {}
    }
  },
  computed: {
    // 本月天数
    daysInMonth() {
      if (!this.yearMonth) return 0
      const [y, m] = this.yearMonth.split('-').map(Number)
      return new Date(y, m, 0).getDate()
    },
    // 本月第一天是星期几（0=日）
    startOffset() {
      if (!this.yearMonth) return 0
      const [y, m] = this.yearMonth.split('-').map(Number)
      return new Date(y, m - 1, 1).getDay()
    },
    // 过滤出本月数据
    filteredData() {
      return this.dailyData || []
    },
    // 所有出现的工种（去重）
    allTypes() {
      const map = {}
      this.filteredData.forEach(item => {
        if (item.typeId && !map[item.typeId]) {
          map[item.typeId] = { typeId: item.typeId, jobTitle: item.jobTitle }
        }
      })
      return Object.values(map)
    }
  },
  watch: {
    allTypes: {
      immediate: true,
      handler(types) {
        types.forEach((t, i) => {
          if (!this.typeColorMap[t.typeId]) {
            this.$set(this.typeColorMap, t.typeId, PALETTE[i % PALETTE.length])
          }
        })
      }
    }
  },
  methods: {
    // 获取某天的所有条目（按 start_time 日期匹配）
    getDayData(day) {
      if (!this.yearMonth) return []
      const dateStr = `${this.yearMonth}-${String(day).padStart(2, '0')}`
      return this.filteredData.filter(item => item.workDate === dateStr)
    },
    isToday(day) {
      const now = new Date()
      const todayStr = `${now.getFullYear()}-${String(now.getMonth() + 1).padStart(2, '0')}-${String(now.getDate()).padStart(2, '0')}`
      if (!this.yearMonth) return false
      return `${this.yearMonth}-${String(day).padStart(2, '0')}` === todayStr
    },
    getTypeColor(typeId) {
      return this.typeColorMap[typeId] || '#909399'
    }
  }
}
</script>

<style scoped>
.gm-calendar {
  user-select: none;
}
.gm-calendar__header {
  display: grid;
  grid-template-columns: repeat(7, 1fr);
  background: #f5f7fa;
  border-radius: 4px 4px 0 0;
  border: 1px solid #ebeef5;
  border-bottom: none;
}
.gm-calendar__weekday {
  text-align: center;
  padding: 8px 0;
  font-size: 13px;
  font-weight: 600;
  color: #606266;
}
.gm-calendar__body {
  display: grid;
  grid-template-columns: repeat(7, 1fr);
  border: 1px solid #ebeef5;
  border-radius: 0 0 4px 4px;
}
.gm-calendar__cell {
  min-height: 90px;
  border-right: 1px solid #ebeef5;
  border-bottom: 1px solid #ebeef5;
  padding: 4px;
  vertical-align: top;
  background: #fff;
  transition: background 0.2s;
}
.gm-calendar__cell:nth-child(7n) {
  border-right: none;
}
.gm-calendar__cell--empty {
  background: #fafafa;
}
.gm-calendar__cell--today .gm-calendar__date {
  background: #409EFF;
  color: #fff;
  border-radius: 50%;
  width: 24px;
  height: 24px;
  display: flex;
  align-items: center;
  justify-content: center;
}
.gm-calendar__cell--has-data {
  background: #f0f9eb;
}
.gm-calendar__date {
  font-size: 13px;
  font-weight: 600;
  color: #303133;
  margin-bottom: 4px;
  width: 24px;
  height: 24px;
  display: flex;
  align-items: center;
  justify-content: center;
}
.gm-calendar__events {
  display: flex;
  flex-direction: column;
  gap: 3px;
}
.gm-calendar__event {
  border-radius: 3px;
  padding: 2px 5px;
  font-size: 11px;
  color: #fff;
  line-height: 1.4;
  overflow: hidden;
}
.gm-calendar__event-type {
  font-weight: 600;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}
.gm-calendar__event-workers {
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
  opacity: 0.9;
}
.gm-calendar__legend {
  margin-top: 12px;
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  gap: 4px;
}
</style>
