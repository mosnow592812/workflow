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
		uploadAvatar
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
				console.log(event)
				// 当设置 multiple 为 true 时, file 为数组格式，否则为对象格式
				let lists = [].concat(event.file);
				// console.log(this.formData.fileList)
				// let fileListLen = this.formData.fileList.length;
				lists.map((item) => {
					this.fileList.push({
						...item,
						status: "uploading",
						message: "上传中",
					});
				});
				for (let i = 0; i < lists.length; i++) {
					const result = await this.uploadFilePromise(lists[i].url);
					let item = this.fileList[fileListLen];
					this.fileList.splice(
						fileListLen,
						1,
						Object.assign(item, {
							status: "success",
							message: "",
							url: result,
						})
					);
					fileListLen++;
				}
				console.log(this.fileList)
			},
			uploadFilePromise(url) {
				// return new Promise((resolve, reject) => {
				// 	let a = uni.uploadFile({
				// 		url: "http://192.168.2.21:7001/upload", // 仅为示例，非真实的接口地址
				// 		filePath: url,
				// 		name: "file",
				// 		formData: {
				// 			user: "test",
				// 		},
				// 		success: (res) => {
				// 			setTimeout(() => {
				// 				resolve(res.data.data);
				// 			}, 1000);
				// 		},
				// 	});
				// });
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
			console.log(JSON.parse(options.param))
			this.formData = JSON.parse(options.param)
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