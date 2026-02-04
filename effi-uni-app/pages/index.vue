<template>
	<view class="content">
		<!-- 巡检员 -->
		<view v-if="isInspector" class="tab-wrap">
			<u-tabs :list="list" @click="click"></u-tabs>
		</view>
		<!-- 普通员工 -->
		<view v-else class="tab-wrap">
			<u-tabs :list="list"></u-tabs>
		</view>
		<!-- 列表 -->
		<view class="task-wrap">
			<view class="u-page">
				<u-list @scrolltolower="scrolltolower">
					<u-list-item v-for="(task, index) in taskList" :key="index" >
						<u-row customStyle="margin: 10px">
							<u-col span="8">
								<u--text :text="`任务：`+task.jobName"></u--text>
							</u-col>
							<u-col span="4" v-if="current === 1"> 
								<u-button text="返工"  size="mini" type="primary"
									@click="handleChangeStatus(task,2)"></u-button>
								<u-button text="结束" @click="handleChangeStatus(task,1)" size="mini" type="error"></u-button>
							</u-col>
							<u-col span="4" v-else>
								<u-button text="开始" size="mini" type="primary"
									@click="handleStartTask(task)"></u-button>
									<u-button text="上传" size="mini" type="error" @click="handleUpload(task)"></u-button>
							</u-col>
						</u-row>
						<u-divider></u-divider>
					</u-list-item>
				</u-list>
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
		updateTaskStatus,
		uploadAvatar
	} from '@/api/effi/task.js'
	export default {
		data() {
			return {
				isInspector: false,
				current: 0,
				list: [{
					name: '任务列表',
					checked: true
				}, {
					name: '巡检列表',
					checked: false
				}],
				taskList: []
			}
		},
		methods: {
			click(e) {
				console.log(e)
				this.current = e.index
				if (e.index === 0) {
					this.queryOwnTask(this.$store.getters.userId)
				} else {
					this.queryAllTask(this.$store.getters.userId)
				}
			},
			handleStartTask(task){
				console.log(task)
				updateTaskStatus({startTime:new Date(),jobId:task.jobId,userId:task.userId}).then(res=>{
					console.log(res)
					uni.showModal({
						title: "已开始工作",
						showCancel: false,
						confirmText: '好的'
					})
					if (this.current === 0) {
						this.queryOwnTask(this.$store.getters.userId)
					} else {
						this.queryAllTask(this.$store.getters.userId)
					}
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
					if (this.current === 0) {
						this.queryOwnTask(this.$store.getters.userId)
					} else {
						this.queryAllTask(this.$store.getters.userId)
					}
				})
			},
			handleUpload(task) {
				console.log(task)
				this.$tab.navigateTo(`/pages/uploadPics?param=${encodeURIComponent(JSON.stringify(task))}`)
			},
			scrolltolower() {
				console.log('触底了...')
			},
			queryOwnTask(userId) {
				console.log(userId)
				queryTaskList(userId).then(res => {
					console.log(res)
					this.taskList = res.rows
				})
			},
			queryAllTask(userId) {
				queryTaskList1(userId).then(res => {
					console.log(res)
					this.taskList = res.rows
				})
			}
		},
		created() {
			// 查询普通数据
			this.queryOwnTask(this.$store.getters.userId)
			// 查询带巡检员数据
			if (this.$store.getters.roles.includes('inspector')) {
				this.isInspector = true
				this.list = [{
					name: '任务列表',
					checked: true
				}, {
					name: '巡检列表',
					checked: false
				}]
			}else{
				this.list = [{
					name: '任务列表',
					checked: true
				}]
			}
		},
		onLoad: function() {}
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