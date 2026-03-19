<template>
	<view class="content">
		<uv-form labelPosition="left" :model="formData" :rules="rules" ref="uForm">
			<uv-form-item label="任务名称" labelWidth="80" borderBottom>
				<text class="job-name">{{ formData.jobName || '—' }}</text>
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
				提交照片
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

				// 全部上传成功后提交，将 effi_task_user.status 改为 3（待巡检）
				try {
					await submitTaskPhotos({
						jobId: this.formData.jobId || '',
						userId: this.formData.userId ?? this.$store.getters.userId ?? undefined
					})
					this.uploading = false
					uni.$uv.toast("提交成功")
					setTimeout(() => uni.navigateBack(), 1500)
				} catch (e) {
					this.uploading = false
					uni.$uv.toast("照片已上传，但状态更新失败，请联系管理员")
				}
			},
			// 单张上传到后端
			uploadOne(url) {
				const formData = {
					jobId: this.formData.jobId || '',
					userId: this.formData.userId ?? this.$store.getters.userId ?? ''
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


<!-- <template>
	<view class="content">
		<uv-form labelPosition="left" :model="formData" :rules="rules" ref="uForm">
			<uv-form-item label="工作名称" labelWidth="80" prop="formData.jobName" borderBottom ref="item1">
				<uv-input v-model="formData.jobName" border="none"></uv-input>
			</uv-form-item>
			<uv-form-item label="工作照片" labelWidth="80" prop="fileList" borderBottom ref="item1">
				<uv-upload :fileList="fileList" @afterRead="afterRead" @delete="deletePic" name="1" multiple
					:maxCount="5" :capture="capture" :compressed="true"></uv-upload>
			</uv-form-item>
		</uv-form>

		<view class="btn-wrap">
			<uv-button type="primary" :loading="uploading" :disabled="fileList.length === 0" @click="handleUpload">
				上传照片
			</uv-button>
		</view>
		<uv-toast ref="toast"></uv-toast>
	</view>
</template>

<script>
	import {
		uploadTaskPhoto
	} from '@/api/effi/task.js'

	export default {
		data() {
			return {
				formData: {},
				fileList: [],
				uploading: false,
				capture: ['album', 'camera'],
				rules: {
					'fileList': {
						type: 'array',
						min: 1,
						max: 5,
						required: true,
						message: '请上传工作照片',
						trigger: ['change']
					}
				}
			}
		},
		methods: {
			// 删除图片（仅移除本地预览）
			deletePic(event) {
				this.fileList.splice(event.index, 1)
			},
			// 选图后仅做本地预览，不触发上传
			afterRead(event) {
				const lists = [].concat(event.file)
				lists.forEach(item => {
					this.fileList.push({
						...item,
						status: 'ready',
						message: ''
					})
				})
				console.log(this.fileList)
			},
			// 点击上传按钮：批量上传所有 ready / failed 的图片
			async handleUpload() {
				const pending = this.fileList
					.map((item, index) => ({ item, index }))
					.filter(({ item }) => item.status !== 'success')
					console.log(this.fileList)
				if (pending.length === 0) {
					// uni.$uv.toast("没有待上传的照片")
					this.$refs.toast.show({
						type: 'default',
						icon: false,
						message: "没有待上传的照片",
					})
					return
				}
				this.uploading = true
				let hasError = false
				
				const res = await this.uploadFilePromise(this.fileList)
				console.log(res)
				return
				// for (const { item, index } of pending) {
				// 	this.$set(this.fileList, index, { ...item, status: 'uploading', message: '上传中' })
				// 	try {
				// 		const url = await this.uploadFilePromise(item.url)
				// 		this.$set(this.fileList, index, { ...item, status: 'success', message: '', url })
				// 	} catch (e) {
				// 		hasError = true
				// 		this.$set(this.fileList, index, { ...item, status: 'failed', message: '上传失败' })
				// 	}
				// }

				this.uploading = false

				if (hasError) {
					// uni.$uv.toast("部分照片上传失败，可重试")
					this.$refs.toast.show({
						type: 'error',
						icon: false,
						message: "部分照片上传失败，可重试",
					})
				} else {
					// uni.$u.toast('上传成功')
					setTimeout(() => uni.navigateBack(), 1500)
					this.$refs.toast.show({
						type: 'success',
						icon: true,
						message: "上传成功",
						complete() { uni.navigateBack() }
					})
				}
			},
			// 调用后端上传接口
			uploadFilePromise(url) {
				const formData = {
					jobId: this.formData.jobId || '',
					userId: this.formData.userId ?? this.$store.getters.userId ?? ''
				}
				console.log(url)
				console.log(formData)
				return uploadTaskPhoto({ filePath: url, formData })
					.then(res => (res && res.url) ? res.url : (res && res.data && res.data.url) ? res.data.url : '')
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
		}
	}
</script>

<style>
	.content {
		width: 90%;
		margin: 5%;
		padding-top: 5%;
		padding: 30px;
		padding-bottom: 80px;
		background-color: #ffffff;
		border-radius: 10px;
	}
	.submit-wrap {
		margin-top: 50px;
	}
	.task-wrap {
		background-color: #ffffff;
		width: 95%;
		height: 500px;
		margin: 2.5%;
		padding: 10rpx;
		overflow: scroll;
	}
</style> -->

<!-- <template>
	<view class="content">
		<uv-notify :message="message" :show="show"></uv-notify>
		<uv-form labelPosition="left" :model="formData" :rules="rules" ref="uForm">
			<uv-form-item label="工作名称" labelWidth="80" prop="formData.jobName" borderBottom ref="item1">
				<uv-input v-model="formData.jobName" border="none"></uv-input>
			</uv-form-item>
			<uv-form-item label="工作照片" labelWidth="80" prop="fileList" borderBottom ref="item1">
				<uv-upload :fileList="fileList" @afterRead="afterRead" @delete="deletePic" name="1" multiple
					:maxCount="5" ></uv-upload>
			</uv-form-item>
		</uv-form>
		<view class="submit-wrap">
			<uv-button type="primary" shape="circle" @click="submit()" text="提交"></uv-button>
		</view>
	</view>
</template>

<script>
	import user from '../store/modules/user'
	import storage from '../utils/storage'
	import { queryTaskList, queryTaskList1, updateTaskStatus, uploadTaskPhoto,uploadTaskUser } from '@/api/effi/task.js'
	export default {
		data() {
			return {
				formData: {},
				fileList: [],
				rules: {
					'effiTaskUserUploadList': {
						type: 'array',
						min: 1,
						max: 5,
						required: true,
						message: '请上传工作照片',
						trigger: ['change']
					}
				},
				message: '',
				show: false
			}
		},
		methods: {
			// 删除图片
			deletePic(event) {
				console.log(event)
				this.fileList.splice(event.index, 1);
			},
			// 新增图片
			async afterRead(event) {
				// 当设置 multiple 为 true 时, file 为数组格式，否则为对象格式
				let lists = [].concat(event.file);
				const startIndex = this.fileList.length;
				lists.forEach((item) => {
					this.fileList.push({
						...item,
						status: "ready",
						message: "",
					});
				});
				console.log(lists)
				// for (let i = 0; i < lists.length; i++) {
				// 	try {
				// 		const res = await this.uploadFilePromise(lists[i].url);
				// 		const item = this.fileList[startIndex + i];
				// 		this.$set(this.fileList, startIndex + i, Object.assign({}, item, {
				// 			status: "success",
				// 			message: "",
				// 			url: res,
				// 		}));
				// 	} catch (e) {
				// 		const item = this.fileList[startIndex + i];
				// 		this.$set(this.fileList, startIndex + i, Object.assign({}, item, {
				// 			status: "failed",
				// 			message: "上传失败",
				// 		}));
				// 	}
				// }
				console.log(this.fileList)
			},
			// 对接后端 POST /effi/taskUserUpload/photo，上传工作照片并关联任务
			uploadFilePromise(url) {
				const formData = {
					jobId: this.formData.jobId || '',
					userId: this.formData.userId ?? this.$store.getters.userId ?? ''
				}
				console.log(formData)
				return uploadTaskPhoto({
					filePath: url,
					formData
				}).then(res => (res && res.url) ? res.url : (res && res.data && res.data.url) ? res.data.url : '')
			},
			submit() {
				console.log(this.formData)
				if(this.formData.effiTaskUserUploadList === null 
				|| this.formData.effiTaskUserUploadList.length === 0){
					uni.showModal({
						title: "请上传图片",
						showCancel: false,
						confirmText: '好的'
					})
				}else{
					updateTaskStatus({status:3,jobId:this.formData.jobId,userId:this.formData.userId}).then(res=>{
						console.log(res)
						if(status === 1){
							uni.showModal({
								title: "上传完成",
								showCancel: false,
								confirmText: '好的'
							})
						}
						this.$tab.navigateBack({delta:1})
					})
				}
				
			},
			queryOwnTask(userId) {
				console.log(userId)
				queryTaskList(userId).then(res => {
					console.log(res)
					this.taskList = res.rows
				})
			}
		},
		created() {


		},
		onLoad: function(options) {
			try {
				this.formData = (options.param && JSON.parse(decodeURIComponent(options.param))) || {}
			} catch (e) {
				this.formData = {}
			}
			console.log(this.formData)
			// 若从任务列表跳转未带 userId，用当前登录用户
			if (this.formData.userId == null && this.$store.getters.userId != null) {
				this.formData.userId = this.$store.getters.userId
			}
		}
	}
</script>

<style>
	.content {
		width: 90%;
		margin: 5%;
		padding-top: 5%;
		padding: 30px;
		padding-bottom: 80px;
		background-color: #ffffff;
		border-radius: 10px;
	}
	.submit-wrap {
		margin-top: 50px;
	}
	.task-wrap {
		background-color: #ffffff;
		width: 95%;
		height: 500px;
		margin: 2.5%;
		padding: 10rpx;
		overflow: scroll;
	}
</style> -->