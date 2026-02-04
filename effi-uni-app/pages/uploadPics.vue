<template>
	<view class="content">
		<u--form labelPosition="left" :model="formData" :rules="rules" ref="uForm">
			<u-form-item label="姓名" prop="formData.jobName" borderBottom ref="item1">
				<u--input v-model="formData.jobName" border="none"></u--input>
			</u-form-item>
			<u-form-item label="上传工作照片" prop="fileList" borderBottom ref="item1">
				<u-upload :fileList="fileList" @afterRead="afterRead" @delete="deletePic" name="1" multiple
					:maxCount="5"></u-upload>
			</u-form-item>

		</u--form>
	</view>
</template>

<script>
	import user from '../store/modules/user'
	import storage from '../utils/storage'
	import {
		queryTaskList,
		queryTaskList1,
		updateTaskStatus,
		uploadTaskPhoto
	} from '@/api/effi/task.js'
	export default {
		data() {
			return {
				formData: {
				},
				fileList: [],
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
						status: "uploading",
						message: "上传中",
					});
				});
				for (let i = 0; i < lists.length; i++) {
					try {
						const res = await this.uploadFilePromise(lists[i].url);
						const item = this.fileList[startIndex + i];
						this.$set(this.fileList, startIndex + i, Object.assign({}, item, {
							status: "success",
							message: "",
							url: res,
						}));
					} catch (e) {
						const item = this.fileList[startIndex + i];
						this.$set(this.fileList, startIndex + i, Object.assign({}, item, {
							status: "failed",
							message: "上传失败",
						}));
					}
				}
			},
			// 对接后端 POST /effi/taskUserUpload/photo，上传工作照片并关联任务
			uploadFilePromise(url) {
				const formData = {
					jobId: this.formData.jobId || '',
					userId: this.formData.userId ?? this.$store.getters.userId ?? ''
				}
				return uploadTaskPhoto({
					filePath: url,
					formData
				}).then(res => (res && res.url) ? res.url : (res && res.data && res.data.url) ? res.data.url : '')
			},
			submit() {
				this.$refs.uForm.validate().then(res => {
					uni.$u.toast('校验通过')
				}).catch(errors => {
					uni.$u.toast('校验失败')
				})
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
			// 若从任务列表跳转未带 userId，用当前登录用户
			if (this.formData.userId == null && this.$store.getters.userId != null) {
				this.formData.userId = this.$store.getters.userId
			}
		}
	}
</script>

<style>
	.task-wrap {
		background-color: #ffffff;
		width: 95%;
		height: 500px;
		margin: 2.5%;
		padding: 10rpx;
		overflow: scroll;
	}
</style>