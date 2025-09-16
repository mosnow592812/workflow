<template>
  <div class="app-container">
    <h4 class="form-header h4">基本信息</h4>
    <el-form ref="form" :model="form" label-width="80px">
      <el-row>
        <el-col :span="8" :offset="2">
          <el-form-item label="用户昵称" prop="nickName">
            <el-input v-model="form.nickName" disabled />
          </el-form-item>
        </el-col>
        <el-col :span="8" :offset="2">
          <el-form-item label="登录账号" prop="userName">
            <el-input  v-model="form.userName" disabled />
          </el-form-item>
        </el-col>
      </el-row>
    </el-form>

    <h4 class="form-header h4">工牌信息</h4>
	<el-row :gutter="12">
	  <el-col :span="4" :key="index" v-for="(item,index) in devices">
	    <el-card shadow="always" :class="{'selected':item.selected}">
			<!-- <img src="https://shadow.elemecdn.com/app/element/hamburger.9cf7b091-55e9-11e9-a976-7f4d0b07eef6.png" class="image"> -->
	        <div style="padding: 14px;color: aliceblue;text-align: center;font-size: 14px;">
				<img src="@/assets/images/device_img.png" class="image" />
				<div>{{item.deviceName}}</div>
				<div>{{ item.imei }}</div>
            </div>
			<div v-if="item.selected" style="position: absolute;top: 0;right: 0;font-size: 36px;">
				<i class="el-icon-s-claim"></i>
			</div>
			<div class="card-bottom">
				<el-button size="small" @click="clickRow(item.imei)" type="info" plain>选中</el-button>
			</div>
	    </el-card>
	  </el-col>
	</el-row>
    <!-- <el-table v-loading="loading" :row-key="getRowKey" @row-click="clickRow"
	 ref="table" @selection-change="handleSelectionChange" 
	 :data="roles.slice((pageNum-1)*pageSize,pageNum*pageSize)">
      <el-table-column label="序号" type="index" align="center">
        <template slot-scope="scope">
          <span>{{(pageNum - 1) * pageSize + scope.$index + 1}}</span>
        </template>
      </el-table-column>
      <el-table-column type="selection" :reserve-selection="true" width="55"></el-table-column>
      <el-table-column label="IMEI" align="center" prop="imei" />
      <el-table-column label="设备名称" align="center" prop="deviceName" />
      <el-table-column label="创建时间" align="center" prop="importTime" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.importTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
    </el-table> -->
    
    <pagination v-show="total>0" :total="total" :page.sync="pageNum" :limit.sync="pageSize" />

    <el-form label-width="100px">
      <el-form-item style="text-align: center;margin-left:-120px;margin-top:30px;">
        <el-button type="primary" @click="submitForm()">提交</el-button>
        <el-button @click="close()">返回</el-button>
      </el-form-item>
    </el-form>
  </div>
</template>

<script>
import { getAuthRole, updateAuthRole, getAuthCard, updateUser } from "@/api/system/user";
import { listDevices, getAuthDevices } from "@/api/effi/devices";

export default {
  name: "IdCard",
  data() {
    return {
       // 遮罩层
      loading: true,
      // 分页信息
      total: 0,
      pageNum: 1,
      pageSize: 10,
      // 选中角色编号
      roleIds:[],
	  // 选中的imei
	  selectImei: '',
      // 工牌信息
      devices: [],
      // 用户信息
      form: {}
    };
  },
  created() {
    const userId = this.$route.params && this.$route.params.userId;
    if (userId) {
      this.loading = true;
      getAuthCard(userId).then((response) => {
        this.form = response.user;
		response.devices.forEach(d=>{
			if(d.imei === response.user.imei){
				d.selected = true
				this.selectImei = response.user.imei
			}else{
				d.selected = false
			}
		})
        this.devices = response.devices;
        this.loading = false;
      });
    }
  },
  methods: {
    /** 单击选中行数据 */
    clickRow(imei) {
		this.selectImei = imei
		this.devices.map(d=>{
			d.selected = d.imei == imei
		})
    },
    // 多选框选中数据
    handleSelectionChange(selection) {
      this.roleIds = selection.map((item) => item.roleId);
    },
    // 保存选中的数据编号
    getRowKey(row) {
      return row.roleId;
    },
    /** 提交按钮 */
    submitForm() {
      const userId = this.form.userId;
	  const userName = this.form.userName;
	  const imei = this.selectImei;
      updateUser({ userId: userId, userName: userName, imei: imei}).then((response) => {
        this.$modal.msgSuccess("授权成功");
        this.close();
      });
    },
    /** 关闭按钮 */
    close() {
      const obj = { path: "/system/user" };
      this.$tab.closeOpenPage(obj);
    },
  },
};
</script>
<style scoped>
	.el-col-4 {
		padding-bottom: 10px;
	}
	.el-card {
		position: relative;
		box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
		background: linear-gradient(to bottom, #92c1ff, #409eff) !important;
	}
	.selected {
		position: relative;
	}
	.card-bottom {
		position: absolute;
		bottom: 0;
		right: 0;
		font-size: 0;
		opacity: 0;
		/* visibility: hidden; */
		/* transform: perspective(100px) translateY(-90px) rotateX(90deg);
		transform-origin: top center; 
		transition: all .3s ease .1s; */
	}
	.el-card:hover .card-bottom {
		opacity: 1;
		/* visibility: visible;
		transform: perspective(300px) translateY(360px) rotateX(90deg); */
	}
	.time {
	    font-size: 13px;
	  }
	  
	  .bottom {
	    margin-top: 13px;
	    line-height: 12px;
	  }
	
	  .button {
	    padding: 0;
	    float: right;
	  }
	
	  .image {
	    width: 100%;
	    display: block;
	  }
	
	  .clearfix:before,
	  .clearfix:after {
	      display: table;
	      content: "";
	  }
	  
	  .clearfix:after {
	      clear: both
	  }
	  .el-icon-s-claim {
		  color: #ff817d;
	  }
</style>