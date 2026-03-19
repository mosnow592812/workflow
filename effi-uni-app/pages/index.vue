<template>
	<view class="content">
		<!-- 巡检员 -->
		<view v-if="isInspector" class="tab-wrap">
			<uv-sticky bgColor="#fff">
				<uv-tabs :list="list" @click="click"></uv-tabs>
			</uv-sticky>
		</view>
		<!-- 普通员工 -->
		<view v-else class="tab-wrap">
			<uv-sticky bgColor="#fff">
				<uv-tabs :list="commonList" @click="click"></uv-tabs>
			</uv-sticky>
		</view>
		<!-- 列表 -->
		<view class="task-wrap">
			<view class="u-page">
				<uv-list @scrolltolower="scrolltolower">
					<uv-list-item v-for="(task, index) in taskList" :key="index" >
						<uv-row customStyle="margin: 10px">
							<uv-col span="8">
								<uv-text :text="`任务：`+task.jobName"></uv-text>
								<view class="album__content" v-if="task.status === 3">
									<uv-album :urls="task.effiTaskUserUploadList" singleSize="50" multipleSize="50"></uv-album>
								</view>
							</uv-col>
							<uv-col span="4" v-if="current === 1"> 
								<uv-button text="返工" v-if="task.status === 3" type="primary"
									@click="handleChangeStatus(task,2)"></uv-button>
								<uv-button text="待整改" v-else  type="success"
											@click="handleUpload(task)"></uv-button>
								<uv-button text="结束" @click="handleChangeStatus(task,1)"  type="error"></uv-button>
							</uv-col>
							<uv-col span="4" v-else>
								<uv-button text="开始" type="primary"
									@click="handleStartTask(task)"></uv-button>
									<uv-button text="上传" type="error" @click="handleUpload(task)"></uv-button>
							</uv-col>
						</uv-row>
						<uv-divider></uv-divider>
					</uv-list-item>
				</uv-list>
			</view>
		</view>
	</view>
</template>

<script>
	import user from '../store/modules/user'
	import storage from '../utils/storage'
	import {
		queryTaskList,
		queryTaskList1,
		updateTaskStatus
	} from '@/api/effi/task.js'
	export default {
		data() {
			return {
				isInspector: false,
				current: 0,
				commonList: [{
					name: '任务列表',
					checked: true,
					status: 0,
					}, {
					name: '待整改',
					checked: false,
					status: 2
				}],
				list: [{
					name: '任务列表',
					checked: true,
					status: 0,
				}, {
					name: '巡检列表',
					checked: false,
					status: 3,
				}, {
					name: '整改列表',
					checked: false,
					status: 2
				}],
				taskList: []
			}
		},
		methods: {
			click(e) {
				console.log(e)
				this.current = e.index
				// if (e.index === 0) {
				// 	this.queryOwnTask(this.$store.getters.userId)
				// } else {
				// 	this.queryAllTask(this.$store.getters.userId)
				// }
				if(this.isInspector){
					if(this.current === 0 || this.current === 2){
						this.queryOwnTask({userId: this.$store.getters.userId,status:e.status})
					}else{
						this.queryAllTask({userId: this.$store.getters.userId,status:e.status})
					}
				}else{
					this.queryOwnTask({userId: this.$store.getters.userId,status:e.status})
				}
			},
			handleStartTask(task){
				updateTaskStatus({startTime:new Date(),jobId:task.jobId,userId:task.userId}).then(res=>{
					console.log(res)
					uni.showModal({
						title: "已开始工作",
						showCancel: false,
						confirmText: '好的'
					})
					if(this.isInspector){
						if(this.current === 0 || this.current === 2){
							this.queryOwnTask({userId: this.$store.getters.userId,status:this.commonList[this.current].status})
						}else{
							this.queryAllTask({userId: this.$store.getters.userId,status:this.list[this.current].status})
						}
					}else{
						this.queryOwnTask({userId: this.$store.getters.userId,status:this.commonList[this.current].status})
					}
					// if (this.current === 0) {
					// 	this.queryOwnTask({userId: this.$store.getters.userId,status:e.status})
					// } else {
					// 	this.queryAllTask({userId: this.$store.getters.userId,status:e.status})
					// }
				})
			},
			handleChangeStatus(task,status){
				console.log(task)
				// 0-未完成；1-已完成；2-返工；3-待巡检；
				updateTaskStatus({status:status,jobId:task.jobId,userId:task.userId}).then(res=>{
					console.log(res)
					if(status === 1){
						uni.showModal({
							title: "任务审核完成",
							showCancel: false,
							confirmText: '好的'
						})
					}
					if(status === 2){
						uni.showModal({
							title: "任务已打回返工",
							showCancel: false,
							confirmText: '好的'
						})
					}
					if(this.isInspector){
						if(this.current === 0 || this.current === 2){
							this.queryOwnTask({userId: this.$store.getters.userId,status:this.commonList[this.current].status})
						}else{
							this.queryAllTask({userId: this.$store.getters.userId,status:this.list[this.current].status})
						}
					}else{
						this.queryOwnTask({userId: this.$store.getters.userId,status:this.commonList[this.current].status})
					}
					// if (this.current === 0) {
					// 	this.queryOwnTask(this.$store.getters.userId)
					// } else {
					// 	this.queryAllTask(this.$store.getters.userId)
					// }
				})
			},
			handleUpload(task) {
				console.log(task)
				this.$tab.navigateTo(`/pages/uploadPics?param=${encodeURIComponent(JSON.stringify(task))}`)
			},
			scrolltolower() {
				console.log('触底了...')
			},
			queryOwnTask(obj) {
				console.log(obj)
				queryTaskList(obj).then(res => {
					console.log(res)
					this.taskList = res.rows
				})
			},
			queryAllTask(obj) {
				queryTaskList1(obj).then(res => {
					let data = res.rows
					data.forEach(d=>{
						let urlList = []
						d.effiTaskUserUploadList.forEach(u=>{
							urlList.push(getApp().globalData.config.baseUrl + u.photoPath)
						})
						d.effiTaskUserUploadList = urlList
					})
					this.taskList = data
				console.log(this.taskList)
				})
			}
		},
		created() {
			// 查询带巡检员数据
			if (this.$store.getters.roles.includes('inspector')) {
				this.isInspector = true
				this.list = [{
					name: '任务列表',
					checked: true,
					status: 0,
				}, {
					name: '巡检列表',
					checked: false,
					status: 3,
				}, {
					name: '整改列表',
					checked: false,
					status: 2
				}]
			}else{
				this.commonList = [{
					name: '任务列表',
					checked: true,
					status: 0,
					}, {
					name: '待整改',
					checked: false,
					status: 2
				}]
			}
			if(this.isInspector){
				if(this.current === 0 || this.current === 2){
					this.queryOwnTask({userId: this.$store.getters.userId,status:this.commonList[this.current].status})
				}else{
					this.queryAllTask({userId: this.$store.getters.userId,status:this.list[this.current].status})
				}
			}else{
				this.queryOwnTask({userId: this.$store.getters.userId,status:this.commonList[this.current].status})
			}
		},
		onLoad: function() {
			console.log('onload')
		},
		onShow() {
			console.log('show')
			if(this.isInspector){
				if(this.current === 0){
					this.queryOwnTask({userId: this.$store.getters.userId,status:this.commonList[this.current].status})
				}else{
					this.queryAllTask({userId: this.$store.getters.userId,status:this.list[this.current].status})
				}
			}else{
				this.queryOwnTask({userId: this.$store.getters.userId,status:this.commonList[this.current].status})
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
	.album {
	    @include flex;
	    align-items: flex-start;
	
	    &__content {
	      margin-left: 10px;
		  margin-top: 10px;
	      flex: 1;
	    }
	  }
</style>