<template>
  <view class="work-page">
    <!-- Tab 导航 -->
    <!-- <view class="tab-wrap"> -->
		<uv-sticky bgColor="#fff">
			<uv-tabs :list="tabList" :current="currentTab" @click="onTabClick" 
			lineColor="#1989fa" activeStyle="color:#1989fa;font-weight:bold;" inactiveStyle="color:#666;"></uv-tabs>
		</uv-sticky>
    <!-- </view> -->

    <!-- 列表区域  :style="{height: listHeight + 'px'}"-->
    <view class="list-wrap">
      <uv-list @scrolltolower="onScrollLower">
        <!-- 空状态 -->
        <uv-list-item v-if="!loading && taskList.length === 0">
          <uv-empty mode="list" text="暂无数据" marginTop="80"></uv-empty>
        </uv-list-item>

        <!-- 任务卡片 -->
        <uv-list-item v-for="(task, index) in taskList" :key="index">
          <view class="task-card">
            <!-- 卡片头部 -->
            <view class="card-header">
              <view class="task-name">
                <uv-icon name="file-text" size="16" color="#1989fa" style="margin-right:6rpx;"></uv-icon>
                <text class="name-text">{{ task.jobName || task.taskName || '未命名任务' }}</text>
              </view>
              <!-- 任务状态标签 -->
              <uv-tags
                :text="getStatusText(task.status)"
                :type="getStatusType(task.status)"
                size="mini"
                shape="circle"
              ></uv-tags>
            </view>

            <!-- 卡片内容 -->
            <view class="card-body">
              <!-- 工作时间 -->
              <view class="info-row" v-if="task.startDate || task.endDate">
                <uv-icon name="calendar" size="14" color="#999"></uv-icon>
                <text class="info-text">{{ formatDate(task.startDate) }} ~ {{ formatDate(task.endDate) }}</text>
              </view>
              <!-- 开始时间（已开始工作时显示） -->
              <view class="info-row" v-if="task.startTime">
                <uv-icon name="clock" size="14" color="#999"></uv-icon>
                <text class="info-text">工作时间：{{ formatDateTime(task.startTime) }}</text>
              </view>
              <!-- 巡检列表额外信息 -->
              <view class="info-row" v-if="currentTab === 1 && isInspector && task.spaceName">
                <uv-icon name="map" size="14" color="#999"></uv-icon>
                <text class="info-text">工作区域：{{ task.spaceName }}</text>
              </view>
              <!-- 整改/待整改 备注 -->
              <view class="info-row" v-if="(currentTab >= 2) && task.remark">
                <uv-icon name="info-circle" size="14" color="#fa8c16"></uv-icon>
                <text class="info-text remark">{{ task.remark }}</text>
              </view>
            </view>

            <!-- 卡片操作按钮 -->
            <view class="card-footer">
              <!-- 任务列表：开始工作 + 上传 -->
              <template v-if="currentTab === 0">
                <uv-button
                  v-if="!task.startTime"
                  text="开始工作"
                  type="primary"
                  size="mini"
                  :loading="task._starting"
                  @click="handleStartWork(task, index)"
                  customStyle="margin-right:16rpx;"
                ></uv-button>
                <uv-button
                  text="上传照片"
                  type="warning"
                  size="mini"
                  @click="handleUpload(task)"
                ></uv-button>
              </template>

              <!-- 巡检列表：返工 + 结束 -->
              <template v-else-if="currentTab === 1 && isInspector">
                <uv-button
                  text="要求返工"
                  type="error"
                  size="mini"
                  @click="handleRework(task)"
                  customStyle="margin-right:16rpx;"
                ></uv-button>
                <uv-button
                  text="审核通过"
                  type="success"
                  size="mini"
                  @click="handleFinish(task)"
                ></uv-button>
              </template>

              <!-- 待整改：上传整改照片 -->
              <template v-else-if="(!isInspector && currentTab === 1) || (isInspector && currentTab === 2)">
                <uv-button
                  text="上传整改"
                  type="warning"
                  size="mini"
                  @click="handleUpload(task)"
                ></uv-button>
              </template>
            </view>
          </view>
        </uv-list-item>
      </uv-list>

      <!-- 加载中 -->
      <uv-loading-icon v-if="loading" mode="circle" text="加载中..." textSize="14" style="padding:30rpx 0;"></uv-loading-icon>
    </view>
  </view>
</template>

<script>
  import {
    queryTaskList2,
    queryInspectList,
    queryReworkList,
    queryAllReworkList,
    startWork,
    updateTaskStatus
  } from '@/api/effi/task.js'

  export default {
    data() {
      return {
        isInspector: false,
        currentTab: 0,
        tabList: [],
        taskList: [],
        loading: false,
        listHeight: 500
      }
    },
    methods: {
      // Tab 点击
      onTabClick(e) {
        if (this.currentTab === e.index) return
        this.currentTab = e.index
        this.loadList()
      },

      // 根据角色和 Tab 索引加载数据
      loadList() {
        const userId = this.$store.getters.userId
        this.taskList = []
        this.loading = true

        let promise
        if (!this.isInspector) {
          // 普通员工：0-任务列表，1-待整改
          if (this.currentTab === 0) {
            promise = queryTaskList2(userId)
          } else {
            promise = queryReworkList(userId)
          }
        } else {
          // 巡检员：0-任务列表，1-巡检列表，2-整改列表
          if (this.currentTab === 0) {
            promise = queryTaskList2(userId)
          } else if (this.currentTab === 1) {
            promise = queryInspectList(userId)
          } else {
            promise = queryAllReworkList(userId)
          }
        }

        promise.then(res => {
          this.taskList = (res.rows || res.data || []).map(item => ({
            ...item,
            _starting: false
          }))
        }).catch(err => {
          console.error('加载失败', err)
          uni.showToast({ title: '加载失败', icon: 'none' })
        }).finally(() => {
          this.loading = false
        })
      },

      // 开始工作
      handleStartWork(task, index) {
        this.$set(this.taskList[index], '_starting', true)
        startWork({
          jobId: task.jobId,
          userId: task.userId || this.$store.getters.userId,
          startTime: this.formatNow()
        }).then(() => {
          uni.showModal({
            title: '已开始工作',
            content: '开始时间已记录',
            showCancel: false,
            confirmText: '好的'
          })
          this.loadList()
        }).catch(() => {
          uni.showToast({ title: '操作失败', icon: 'none' })
        }).finally(() => {
          if (this.taskList[index]) {
            this.$set(this.taskList[index], '_starting', false)
          }
        })
      },

      // 要求返工
      handleRework(task) {
        uni.showModal({
          title: '确认返工',
          content: `确认要求 "${task.jobName || '该任务'}" 返工？`,
          confirmText: '确认',
          cancelText: '取消',
          success: (res) => {
            if (res.confirm) {
              updateTaskStatus({
                status: 2,
                jobId: task.jobId,
                userId: task.userId
              }).then(() => {
                uni.showToast({ title: '已要求返工', icon: 'success' })
                this.loadList()
              })
            }
          }
        })
      },

      // 审核通过
      handleFinish(task) {
        uni.showModal({
          title: '确认审核',
          content: `确认审核通过 "${task.jobName || '该任务'}"？`,
          confirmText: '通过',
          cancelText: '取消',
          success: (res) => {
            if (res.confirm) {
              updateTaskStatus({
                status: 1,
                jobId: task.jobId,
                userId: task.userId
              }).then(() => {
                uni.showToast({ title: '审核通过', icon: 'success' })
                this.loadList()
              })
            }
          }
        })
      },

      // 跳转上传页面
      handleUpload(task) {
        this.$tab.navigateTo(`/pages/uploadPics?param=${encodeURIComponent(JSON.stringify(task))}`)
      },

      // 触底加载更多（预留）
      onScrollLower() {
        console.log('触底...')
      },

      // 状态文字
      getStatusText(status) {
        const map = { 0: '未开始', 1: '已完成', 2: '待整改', 3: '待巡检' }
        return map[status] || '未知'
      },

      // 状态颜色
      getStatusType(status) {
        const map = { 0: 'info', 1: 'success', 2: 'error', 3: 'warning' }
        return map[status] || 'info'
      },

      // 日期格式化 yyyy-MM-dd
      formatDate(val) {
        if (!val) return '--'
        const d = new Date(val)
        if (isNaN(d.getTime())) return val
        const y = d.getFullYear()
        const m = String(d.getMonth() + 1).padStart(2, '0')
        const day = String(d.getDate()).padStart(2, '0')
        return `${y}-${m}-${day}`
      },

      // 日期时间格式化
      formatDateTime(val) {
        if (!val) return '--'
        const d = new Date(val)
        if (isNaN(d.getTime())) return val
        const y = d.getFullYear()
        const m = String(d.getMonth() + 1).padStart(2, '0')
        const day = String(d.getDate()).padStart(2, '0')
        const h = String(d.getHours()).padStart(2, '0')
        const min = String(d.getMinutes()).padStart(2, '0')
        return `${y}-${m}-${day}`
      },

      // 当前时间字符串
      formatNow() {
        return this.formatDateTime(new Date()) + ':00'
      }
    },

    created() {
      this.isInspector = this.$store.getters.roles && this.$store.getters.roles.includes('inspector')

      if (this.isInspector) {
        this.tabList = [
          { name: '任务列表' },
          { name: '巡检列表' },
          { name: '整改列表' }
        ]
      } else {
        this.tabList = [
          { name: '任务列表' },
          { name: '待整改' }
        ]
      }

      this.loadList()
    },

    onShow() {
      // 从上传页返回时刷新列表
      if (this.tabList.length > 0) {
        this.loadList()
      }
    },

    onReady() {
      // 动态计算列表高度
      const sysInfo = uni.getSystemInfoSync()
      const tabHeight = uni.upx2px ? uni.upx2px(88) : 44
      this.listHeight = sysInfo.windowHeight - tabHeight - (sysInfo.statusBarHeight || 0)
    }
  }
</script>

<style lang="scss">
  .work-page {
    min-height: 100vh;
    background-color: #f5f6fa;
    display: flex;
    flex-direction: column;
  }

  .tab-wrap {
    background-color: #ffffff;
    box-shadow: 0 2rpx 8rpx rgba(0, 0, 0, 0.06);
    position: sticky;
    top: 0;
    z-index: 10;
  }

  .list-wrap {
    flex: 1;
    padding: 20rpx 24rpx;
  }

  .task-card {
    background-color: #ffffff;
    border-radius: 16rpx;
    padding: 24rpx 28rpx;
    margin-bottom: 20rpx;
    box-shadow: 0 2rpx 12rpx rgba(0, 0, 0, 0.06);
  }

  .card-header {
    display: flex;
    flex-direction: row;
    align-items: center;
    justify-content: space-between;
    margin-bottom: 16rpx;
  }

  .task-name {
    display: flex;
    flex-direction: row;
    align-items: center;
    flex: 1;
    margin-right: 16rpx;
  }

  .name-text {
    font-size: 30rpx;
    font-weight: 600;
    color: #333;
    flex: 1;
    overflow: hidden;
    text-overflow: ellipsis;
    white-space: nowrap;
  }

  .card-body {
    margin-bottom: 20rpx;
  }

  .info-row {
    display: flex;
    flex-direction: row;
    align-items: center;
    margin-bottom: 8rpx;
  }

  .info-text {
    font-size: 24rpx;
    color: #999;
    margin-left: 8rpx;
  }

  .info-text.remark {
    color: #fa8c16;
  }

  .card-footer {
    display: flex;
    flex-direction: row;
    align-items: center;
    justify-content: flex-end;
    padding-top: 16rpx;
    border-top: 1rpx solid #f0f0f0;
  }
</style>
