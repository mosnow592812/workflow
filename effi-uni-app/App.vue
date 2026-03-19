<script>
	import config from './config'
	import store from '@/store'
	import {
		getToken
	} from '@/utils/auth'

	export default {
		onLaunch: function() {
			this.initApp()
			console.log(uni.$uv.os())
			console.log(uni.$uv.sys())
			console.log(uni.$uv.trim(' abc ')); // 去除两端空格
			console.log(uni.$uv.random(1, 3)); //获取随机数
		},
		onReady() {
			console.log(this.$uv.getRect('.demo'))
		},
		methods: {
			// 初始化应用
			initApp() {
				// 初始化应用配置
				this.initConfig()
				// 检查用户登录状态
				//#ifdef H5
				this.checkLogin()
				//#endif
			},
			initConfig() {
				this.globalData.config = config
			},
			checkLogin() {
				if (!getToken()) {
					this.$tab.reLaunch('/pages/login')
				}
			}
		}
	}
</script>

<style lang="scss">
	// @import "~uview-ui/theme.scss";
	// @import "~uview-ui/index.scss";
	@import './static/scss/index.scss';
</style>