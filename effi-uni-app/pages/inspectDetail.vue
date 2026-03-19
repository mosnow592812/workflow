<template>
	<view class="page">
		<!-- 任务信息 -->
		<view class="info-card">
			<view class="info-row">
				<text class="info-label">任务名称</text>
				<text class="info-value">{{ task.jobName || '—' }}</text>
			</view>
			<view class="info-row">
				<text class="info-label">员工姓名</text>
				<text class="info-value">{{ task.nickName || '—' }}</text>
			</view>
			<view class="info-row" v-if="task.spaceName">
				<text class="info-label">工作区域</text>
				<text class="info-value">{{ task.spaceName }}</text>
			</view>
		</view>

		<!-- 加载中 -->
		<view v-if="loading" class="loading-wrap">
			<uv-loading-icon mode="circle" text="加载照片中..." textSize="14"></uv-loading-icon>
		</view>

		<view v-else>
			<!-- 处理前照片（第一次上传） -->
			<view class="section">
				<view class="section-title">
					<view class="title-bar blue"></view>
					<text class="title-text">处理前照片</text>
					<text class="title-count">（{{ round1List.length }} 张）</text>
				</view>
				<view v-if="round1List.length === 0" class="empty-tip">
					<text>暂无照片</text>
				</view>
				<view v-else class="photo-grid">
					<view v-for="(item, idx) in round1List" :key="'r1_' + idx" class="photo-item">
						<image :src="getPhotoUrl(item.photoPath)" mode="aspectFill" class="photo-img"
							@click="previewPhoto(round1List, idx)"></image>
					</view>
				</view>
			</view>

			<!-- 处理后照片（第二次上传） -->
			<view class="section">
				<view class="section-title">
					<view class="title-bar green"></view>
					<text class="title-text">处理后照片</text>
					<text class="title-count">（{{ round2List.length }} 张）</text>
				</view>
				<view v-if="round2List.length === 0" class="empty-tip">
					<text>暂无照片（员工尚未上传处理后照片）</text>
				</view>
				<view v-else class="photo-grid">
					<view v-for="(item, idx) in round2List" :key="'r2_' + idx" class="photo-item">
						<image :src="getPhotoUrl(item.photoPath)" mode="aspectFill" class="photo-img"
							@click="previewPhoto(round2List, idx)"></image>
					</view>
				</view>
			</view>

			<!-- 返工历史照片（如有多轮返工，round>2 的照片） -->
			<view v-if="reworkGroups.length > 0">
				<view v-for="(group, gIdx) in reworkGroups" :key="'rw_' + gIdx" class="section">
					<view class="section-title">
						<view class="title-bar orange"></view>
						<text class="title-text">返工后照片（第 {{ gIdx + 1 }} 次整改）</text>
						<text class="title-count">（{{ group.length }} 张）</text>
					</view>
					<view class="photo-grid">
						<view v-for="(item, idx) in group" :key="'rwp_' + idx" class="photo-item">
							<image :src="getPhotoUrl(item.photoPath)" mode="aspectFill" class="photo-img"
								@click="previewPhoto(group, idx)"></image>
						</view>
					</view>
				</view>
			</view>
		</view>

		<!-- 底部操作按钮（巡检员操作） -->
		<view class="footer-btn-wrap">
			<uv-button
				text="要求返工"
				type="error"
				:loading="submitting"
				:disabled="submitting || round2List.length === 0"
				customStyle="margin-right:24rpx;flex:1;"
				@click="handleRework"
			></uv-button>
			<uv-button
				text="审核通过"
				type="success"
				:loading="submitting"
				:disabled="submitting || round2List.length === 0"
				customStyle="flex:1;"
				@click="handleFinish"
			></uv-button>
		</view>

		<uv-toast ref="toast"></uv-toast>
	</view>
</template>

<script>
	import { getTaskPhotos, updateTaskStatus } from '@/api/effi/task.js'

	export default {
		data() {
			return {
				task: {},
				loading: false,
				submitting: false,
				round1List: [],   // 处理前（round=1）
				round2List: [],   // 处理后（round=2）
				reworkGroups: []  // round>2 按轮次分组
			}
		},
		methods: {
			loadPhotos() {
				this.loading = true
				getTaskPhotos({ jobId: this.task.jobId, userId: this.task.userId })
					.then(res => {
						this.round1List = res.round1 || []
						this.round2List = res.round2 || []
						// 处理 round>2 的返工照片（如有多轮返工上传），数据中暂时无此情况
						this.reworkGroups = []
					})
					.catch(() => {
						uni.showToast({ title: '照片加载失败', icon: 'none' })
					})
					.finally(() => {
						this.loading = false
					})
			},

			// 拼接完整图片 URL
			getPhotoUrl(photoPath) {
				if (!photoPath) return ''
				if (photoPath.startsWith('http')) return photoPath
				// photoPath 是相对路径，拼接服务器地址
				const baseUrl = uni.getStorageSync('serverUrl') || ''
				return baseUrl + photoPath
			},

			// 预览图片
			previewPhoto(list, current) {
				const urls = list.map(item => this.getPhotoUrl(item.photoPath))
				uni.previewImage({ urls, current: urls[current] })
			},

			// 要求返工
			handleRework() {
				uni.showModal({
					title: '确认返工',
					content: `确认要求 "${this.task.jobName || '该任务'}" 返工？`,
					confirmText: '确认',
					cancelText: '取消',
					success: (res) => {
						if (res.confirm) {
							this.submitting = true
							updateTaskStatus({
								status: 2,
								jobId: this.task.jobId,
								userId: this.task.userId
							}).then(() => {
								uni.showToast({ title: '已要求返工', icon: 'success' })
								setTimeout(() => uni.navigateBack(), 1500)
							}).catch(() => {
								uni.showToast({ title: '操作失败', icon: 'none' })
							}).finally(() => {
								this.submitting = false
							})
						}
					}
				})
			},

			// 审核通过
			handleFinish() {
				uni.showModal({
					title: '确认审核',
					content: `确认审核通过 "${this.task.jobName || '该任务'}"？`,
					confirmText: '通过',
					cancelText: '取消',
					success: (res) => {
						if (res.confirm) {
							this.submitting = true
							updateTaskStatus({
								status: 1,
								jobId: this.task.jobId,
								userId: this.task.userId
							}).then(() => {
								uni.showToast({ title: '审核通过', icon: 'success' })
								setTimeout(() => uni.navigateBack(), 1500)
							}).catch(() => {
								uni.showToast({ title: '操作失败', icon: 'none' })
							}).finally(() => {
								this.submitting = false
							})
						}
					}
				})
			}
		},

		onLoad(options) {
			try {
				this.task = (options.param && JSON.parse(decodeURIComponent(options.param))) || {}
			} catch (e) {
				this.task = {}
			}
			if (this.task.jobId) {
				this.loadPhotos()
			}
		}
	}
</script>

<style lang="scss">
	.page {
		min-height: 100vh;
		background-color: #f5f6fa;
		padding-bottom: 140rpx;
	}

	.info-card {
		background: #fff;
		padding: 28rpx 32rpx;
		margin-bottom: 16rpx;
	}

	.info-row {
		display: flex;
		flex-direction: row;
		align-items: center;
		margin-bottom: 12rpx;
	}

	.info-row:last-child {
		margin-bottom: 0;
	}

	.info-label {
		font-size: 26rpx;
		color: #999;
		width: 140rpx;
		flex-shrink: 0;
	}

	.info-value {
		font-size: 28rpx;
		color: #333;
		flex: 1;
	}

	.loading-wrap {
		padding: 60rpx 0;
		display: flex;
		justify-content: center;
	}

	.section {
		background: #fff;
		margin-bottom: 16rpx;
		padding: 24rpx 28rpx;
	}

	.section-title {
		display: flex;
		flex-direction: row;
		align-items: center;
		margin-bottom: 20rpx;
	}

	.title-bar {
		width: 8rpx;
		height: 32rpx;
		border-radius: 4rpx;
		margin-right: 12rpx;
		flex-shrink: 0;
	}

	.title-bar.blue { background-color: #1989fa; }
	.title-bar.green { background-color: #07c160; }
	.title-bar.orange { background-color: #fa8c16; }

	.title-text {
		font-size: 30rpx;
		font-weight: 600;
		color: #333;
	}

	.title-count {
		font-size: 24rpx;
		color: #999;
		margin-left: 8rpx;
	}

	.empty-tip {
		padding: 20rpx 0;
		text-align: center;
		font-size: 26rpx;
		color: #bbb;
	}

	.photo-grid {
		display: flex;
		flex-direction: row;
		flex-wrap: wrap;
		gap: 12rpx;
	}

	.photo-item {
		width: calc((100% - 24rpx) / 3);
	}

	.photo-img {
		width: 100%;
		height: 200rpx;
		border-radius: 8rpx;
		background-color: #f0f0f0;
	}

	.footer-btn-wrap {
		position: fixed;
		bottom: 0;
		left: 0;
		right: 0;
		background: #fff;
		padding: 20rpx 32rpx;
		padding-bottom: calc(20rpx + env(safe-area-inset-bottom));
		display: flex;
		flex-direction: row;
		box-shadow: 0 -2rpx 12rpx rgba(0,0,0,0.08);
	}
</style>
