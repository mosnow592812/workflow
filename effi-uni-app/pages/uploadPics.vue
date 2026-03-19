<template>
	<view class="content">
		<uv-form labelPosition="left" :model="formData" :rules="rules" ref="uForm">
			<uv-form-item label="任务名称" labelWidth="80" borderBottom>
				<text class="job-name">{{ formData.jobName || '—' }}</text>
			</uv-form-item>
			<!-- 上传轮次提示 -->
			<uv-form-item borderBottom>
				<view class="round-tip">
					<uv-icon :name="uploadRound === 1 ? 'photo' : 'checkmark-circle'" size="16"
						:color="uploadRound === 1 ? '#1989fa' : '#07c160'" style="margin-right:8rpx;"></uv-icon>
					<text class="round-text">
						{{ uploadRound === 1 ? '第一次上传：请上传处理前照片' : '第二次上传：请上传处理后照片' }}
					</text>
				</view>
			</uv-form-item>
			<uv-form-item label="工作照片" labelWidth="80" prop="fileList" borderBottom>
				<uv-upload :fileList="fileList" @afterRead="afterRead" @delete="deletePic"
					name="1" multiple :maxCount="5" :disabled="uploading"></uv-upload>
			</uv-form-item>
		</uv-form>

		<!-- 进度提示 -->
		<view v-if="uploading" class="progress-wrap">
			<uv-loading-icon mode="circle" size="28"></uv-loading-icon>
			<text class="progress-text">正在上传 {{ doneCount }}/{{ totalCount }} 张...</text>
		</view>

		<view class="btn-wrap">
			<uv-button type="primary" :loading="uploading"
				:disabled="fileList.length === 0 || uploading"
				@click="handleUpload">
				{{ uploadRound === 1 ? '提交处理前照片' : '提交处理后照片' }}
			</uv-button>
		</view>
		<uv-toast ref="toast"></uv-toast>
	</view>
</template>

<script>
	import { uploadTaskPhoto, submitTaskPhotos } from '@/api/effi/task.js'

	export default {
		data() {
			return {
				formData: {},
				fileList: [],
				uploading: false,
				doneCount: 0,
				totalCount: 0,
				// 1=第一次（处理前），2=第二次（处理后）
				uploadRound: 1,
				rules: {
					fileList: {
						type: 'array',
						min: 1,
						max: 5,
						required: true,
						message: '请至少上传一张工作照片',
						trigger: ['change']
					}
				}
			}
		},
		methods: {
			// 选图后仅本地预览
			afterRead(event) {
				[].concat(event.file).forEach(item => {
					this.fileList.push({ ...item, status: 'ready', message: '' })
				})
			},
			// 删除本地预览（上传中不允许删除）
			deletePic(event) {
				if (this.uploading) return
				this.fileList.splice(event.index, 1)
			},
			// 点击"提交照片"：逐张上传 → 全部成功后调 submit 更新状态
			async handleUpload() {
				const pending = this.fileList
					.map((item, index) => ({ item, index }))
					.filter(({ item }) => item.status !== 'success')

				if (pending.length === 0) {
					uni.$uv.toast("没有待上传的照片")
					return
				}

				this.uploading = true
				this.doneCount = 0
				this.totalCount = pending.length
				let hasError = false

				for (const { item, index } of pending) {
					this.$set(this.fileList, index, { ...item, status: 'uploading', message: '上传中' })
					try {
						const url = await this.uploadOne(item.url)
						this.$set(this.fileList, index, { ...item, status: 'success', message: '', url })
						this.doneCount++
					} catch (e) {
						hasError = true
						this.$set(this.fileList, index, { ...item, status: 'failed', message: '上传失败' })
					}
				}

				if (hasError) {
					this.uploading = false
					uni.$uv.toast("部分照片上传失败，可重试")
					return
				}

				// 全部上传成功后提交状态
				// round=1 → status=4（进行中），round=2 → status=3（待巡检）
				try {
					await submitTaskPhotos({
						jobId: this.formData.jobId || '',
						userId: this.formData.userId ?? this.$store.getters.userId ?? undefined,
						remark: String(this.uploadRound)
					})
					this.uploading = false
					const msg = this.uploadRound === 1
						? '处理前照片提交成功，请完成工作后上传处理后照片'
						: '处理后照片提交成功，等待巡检员审核'
					uni.showModal({
						title: '提交成功',
						content: msg,
						showCancel: false,
						confirmText: '好的',
						success: () => uni.navigateBack()
					})
				} catch (e) {
					this.uploading = false
					uni.$uv.toast("照片已上传，但状态更新失败，请联系管理员")
				}
			},
			// 单张上传到后端（携带 uploadRound）
			uploadOne(url) {
				const formData = {
					jobId: this.formData.jobId || '',
					userId: this.formData.userId ?? this.$store.getters.userId ?? '',
					uploadRound: this.uploadRound
				}
				return uploadTaskPhoto({ filePath: url, formData })
					.then(res => (res && res.url) ? res.url
						: (res && res.data && res.data.url) ? res.data.url : '')
			}
		},
		onLoad(options) {
			try {
				this.formData = (options.param && JSON.parse(decodeURIComponent(options.param))) || {}
			} catch (e) {
				this.formData = {}
			}
			if (this.formData.userId == null && this.$store.getters.userId != null) {
				this.formData.userId = this.$store.getters.userId
			}
			// 根据 status 判断当前是第几次上传：
			// status=0（未开始/第一次）→ round=1
			// status=4（进行中/第二次）→ round=2
			// status=2（返工）→ round=2（上传整改照片，归为第二次）
			const s = Number(this.formData.status)
			if (s === 4 || s === 2) {
				this.uploadRound = 2
			} else {
				this.uploadRound = 1
			}
		}
	}
</script>

<style>
	.content {
		padding: 20rpx;
	}

	.job-name {
		font-size: 28rpx;
		color: #333;
	}

	.round-tip {
		display: flex;
		flex-direction: row;
		align-items: center;
		padding: 8rpx 0;
	}

	.round-text {
		font-size: 26rpx;
		color: #1989fa;
		font-weight: 500;
	}

	.progress-wrap {
		display: flex;
		align-items: center;
		padding: 20rpx 30rpx;
		color: #666;
	}

	.progress-text {
		margin-left: 16rpx;
		font-size: 26rpx;
	}

	.btn-wrap {
		margin: 40rpx 20rpx 20rpx;
	}
</style>
