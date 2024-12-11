<template>
  <div class="app-container">

    <el-tabs v-model="activeName" type="card" @tab-click="handleClick">
      <el-tab-pane label="轮播图设置" name="banner">
        <el-row :gutter="10" class="mb8">
          <el-col :span="1.5">
            <el-button
              type="primary"
              plain
              icon="el-icon-plus"
              size="mini"
              @click="handleAdd"
            >新增</el-button>
          </el-col>
        </el-row>
        <el-table :data="bannerList">
          <el-table-column label="图片" align="center" prop="image">
            <template slot-scope="scope">
              <image-preview :src="appBaseUrl + scope.row.image" :width="50" :height="50"/>
            </template>
          </el-table-column>
          <el-table-column label="标题" align="center" prop="title" />
          <el-table-column label="操作" align="center" class-name="small-padding">
            <template slot-scope="scope">
              <el-button
                size="mini"
                type="text"
                icon="el-icon-edit"
                @click="handleUpdate(scope.row, scope.$index)"
              >修改</el-button>
              <el-button
                size="mini"
                type="text"
                icon="el-icon-delete"
                @click="handleDelete(scope.row, scope.$index)"
              >删除</el-button>
            </template>
          </el-table-column>
        </el-table>

        <el-dialog :title="title" :visible.sync="open" width="500px" append-to-body>
          <el-form ref="bannerForm" :model="bannerForm" :rules="rules" label-width="120px">
            <el-form-item label="商品图片" prop="image">
              <el-upload
                class="avatar-uploader"
                :action="uploadImgUrl"
                :headers="headers"
                :show-file-list="false"
                :on-success="handleAvatarSuccess"
                :before-upload="beforeAvatarUpload">
                <img v-if="bannerForm.image" :src="appBaseUrl + bannerForm.image" class="avatar">
                <i v-else class="el-icon-plus avatar-uploader-icon"></i>
              </el-upload>
            </el-form-item>
            <el-form-item label="商品标题" prop="title">
              <el-input v-model="bannerForm.title" placeholder="请输入标题" />
            </el-form-item>
          </el-form>
          <div slot="footer" class="dialog-footer">
            <el-button type="primary" @click="submitForm('banner')">确 定</el-button>
            <el-button @click="cancel">取 消</el-button>
          </div>
        </el-dialog>

      </el-tab-pane>

      <!-- -->
      <el-tab-pane label="每日一练" name="dailyExam">
        <div style="width: 60%;margin:auto;">
          <el-form :label-position="'left'" label-width="160px" :model="dailyForm">
            <el-form-item label="试题总数">
              <el-input-number v-model="dailyForm.count" :min="0" :max="100" />
            </el-form-item>
            <el-form-item label="单选题比例 %">
              <el-input-number v-model="dailyForm.radioPercent" @change="handleChange" :min="0" :max="dailyANum+dailyForm.radioPercent"></el-input-number>
            </el-form-item>
            <el-form-item label="多选题比例 %">
              <el-input-number v-model="dailyForm.multiplePercent" @change="handleChange" :min="0" :max="dailyANum+dailyForm.multiplePercent"></el-input-number>
            </el-form-item>
            <el-form-item label="不定项比例 %">
              <el-input-number v-model="dailyForm.indefinitePercent" @change="handleChange" :min="0" :max="dailyANum+dailyForm.indefinitePercent"></el-input-number>
            </el-form-item>
            <el-form-item label="判断题比例 %">
              <el-input-number v-model="dailyForm.judgePercent" @change="handleChange" :min="0" :max="dailyANum+dailyForm.judgePercent"></el-input-number>
            </el-form-item>
            <el-form-item label="主观题比例 %">
              <el-input-number v-model="dailyForm.subjectivePercent" @change="handleChange" :min="0" :max="dailyANum+dailyForm.subjectivePercent"></el-input-number>
            </el-form-item>
            <el-form-item>
              <el-button type="primary" @click="()=>{submitForm('daily')}">确 定</el-button>
            </el-form-item>
          </el-form>
        </div>
      </el-tab-pane>

      <!-- -->
      <el-tab-pane label="智能模考" name="mindExam">
        <div style="width: 60%;margin:auto;">
          <el-form :label-position="'left'" label-width="160px" :model="mindForm">
            <el-form-item label="单选题比例 %">
              <el-input-number v-model="mindForm.radioPercent" @change="handleChange2" :min="0" :max="mindANum+mindForm.radioPercent"></el-input-number>
            </el-form-item>
            <el-form-item label="多选题比例 %">
              <el-input-number v-model="mindForm.multiplePercent" @change="handleChange2" :min="0" :max="mindANum+mindForm.multiplePercent"></el-input-number>
            </el-form-item>
            <el-form-item label="不定项比例 %">
              <el-input-number v-model="mindForm.indefinitePercent" @change="handleChange2" :min="0" :max="mindANum+mindForm.indefinitePercent"></el-input-number>
            </el-form-item>
            <el-form-item label="判断题比例 %">
              <el-input-number v-model="mindForm.judgePercent" @change="handleChange2" :min="0" :max="mindANum+mindForm.judgePercent"></el-input-number>
            </el-form-item>
            <el-form-item label="主观题比例 %">
              <el-input-number v-model="mindForm.subjectivePercent" @change="handleChange2" :min="0" :max="mindANum+mindForm.subjectivePercent"></el-input-number>
            </el-form-item>
            <el-form-item>
              <el-button type="primary" @click="()=>{submitForm('mind')}">确 定</el-button>
            </el-form-item>
          </el-form>
        </div>
      </el-tab-pane>

      <el-tab-pane label="客服信息" name="wxService">
        <div style="width: 60%;margin:auto;">
        <el-form :label-position="'left'" label-width="160px" :model="wxForm">
          <el-form-item label="联系手机号">
            <el-input v-model="wxForm.mobile" />
          </el-form-item>
          <el-form-item label="微信客服号">
            <el-input v-model="wxForm.wxNum" />
          </el-form-item>
          <el-form-item>
            <el-button type="primary" @click="()=>{submitForm('wx')}">确 定</el-button>
          </el-form-item>
        </el-form>
        </div>
      </el-tab-pane>
    </el-tabs>

  </div>
</template>
<script>
import { listSetting, getSetting, addSetting, updateSetting  } from "@/api/education/setting";
import {getToken} from "@/utils/auth";

const configDic = {
  banner: '轮播图设置',
  dailyExam: '每日一练',
  mindExam: '智能模考',
  wxService: '微信客服',
};

const percentAll = 100;

export default {
  name: "Setting",
  data() {
    return {
      activeName: 'dailyExam',
      dailyANum: 100,
      mindANum: 100,
      title: "",
      open: false,// 是否显示弹出层
      bannerForm:{},
      bannerIndex: 0,
      bannerId: 0,
      bannerList:[
        {},{}
      ],
      appBaseUrl: process.env.VUE_APP_BASE_API,
      uploadImgUrl: process.env.VUE_APP_BASE_API + "/common/upload", // 上传的图片服务器地址
      headers: {
        Authorization: "Bearer " + getToken(),
      },
      // 表单参数
      dailyId: 0,
      dailyForm: {
        count: 20,
        radioPercent: 0.0,
        multiplePercent: 0.0,
        indefinitePercent: 0.0,
        judgePercent: 0.0,
        subjectivePercent: 0.0
      },
      mindId: 0,
      mindForm: {
        radioPercent: 0.0,
        multiplePercent: 0.0,
        indefinitePercent: 0.0,
        judgePercent: 0.0,
        subjectivePercent: 0.0
      },
      wxForm: {
        mobile: '手机号',
        wxNum: '微信号'
      },
      // 表单校验
      rules: {
        createTime: [
          { required: true, message: "创建时间不能为空", trigger: "blur" }
        ],
        updateTime: [
          { required: true, message: "更新时间不能为空", trigger: "blur" }
        ],
      }
    };
  },
  created() {
    this.getList();
  },
  methods: {
    /** 查询前端系统设置列表 */
    handleChange(value) {
      this.dailyANum = percentAll - (this.dailyForm.radioPercent +
        this.dailyForm.multiplePercent +
        this.dailyForm.indefinitePercent +
        this.dailyForm.judgePercent +
        this.dailyForm.subjectivePercent);
      console.log(value);
    },
    handleChange2(value) {
      this.mindANum = percentAll - (this.mindForm.radioPercent +
        this.mindForm.multiplePercent +
        this.mindForm.indefinitePercent +
        this.mindForm.judgePercent +
        this.mindForm.subjectivePercent);
      console.log(value);
    },
    handleClick(tab, event) {
      // console.log(tab, event);
    },
    getList() {
      listSetting(this.queryParams).then(response => {
        let settingList = response.rows;
        settingList.forEach(item => {
          let type = item.confIdentify;
          let confJson = item.confJson;

          if(type == 'banner') {
            this.bannerId = item.id;
            this.bannerList = eval(`(${confJson})`);
          } else if(type == 'daily') {
            this.dailyId = item.id;
            this.dailyForm = eval(`(${confJson})`);
          } else if(type == 'mind') {
            this.mindId = item.id;
            this.mindForm = eval(`(${confJson})`);
          } else if(type == 'wx') {
            this.wxId = item.id;
            this.wxForm = eval(`(${confJson})`);
          }
        });
      });
    },
    /** 修改按钮操作 */
    handleUpdate(row, index) {
      this.reset();
      this.bannerIndex = index;
      this.bannerForm = this.bannerList[index];
      this.open = true;
      this.title = "修改Banner";
    },
    beforeAvatarUpload(file){
      // 校检文件大小
      if (this.fileSize) {
        const isLt = file.size / 1024 / 1024 < this.fileSize;
        if (!isLt) {
          this.$message.error(`上传文件大小不能超过 ${this.fileSize} MB!`);
          return false;
        }
      }
      return true;
    },
    handleAvatarSuccess(res){
      if (res.code == 200) {
        this.bannerForm.image = res.fileName; // process.env.VUE_APP_BASE_API
      } else {
        this.$message.error("图片上传失败");
      }
    },
    // 取消按钮
    cancel() {
      this.open = false;
      this.reset();
    },
    // 表单重置
    reset() {
      this.bannerForm = {
        title: null,
        image: null,
      };
      this.resetForm("bannerForm");
    },
    handleAdd() {
      this.reset();
      this.open = true;
      this.title = "添加Banner";
      this.bannerIndex = -1;
    },
    /** 删除按钮操作 */
    handleDelete(row, index) {
      let that = this;
      this.$modal.confirm('是否确认删除？').then(function() {
        that.bannerList.splice(index, 1);
        that.bannerForm = that.bannerList[0];
        that.submitForm('banner');
      });
    },
    /** 提交按钮 */
    submitForm(type) {
      let confJsonStr = '';
      let formId = 0;
      if(type == 'banner') {
        if(this.bannerIndex > -1) {
          this.bannerList[this.bannerIndex] = this.bannerForm;
        } else {
          this.bannerList.push(this.bannerForm);
        }
        confJsonStr = JSON.stringify(this.bannerList);
        formId = this.bannerId;
      } else if(type == 'daily') {
        confJsonStr = JSON.stringify(this.dailyForm);
        formId = this.dailyId;
      } else if(type == 'mind') {
        confJsonStr = JSON.stringify(this.mindForm);
        formId = this.mindId;
      } else if(type == 'wx') {
        confJsonStr = JSON.stringify(this.wxForm);
        formId = this.wxId;
      }

      let formData = {
        confIdentify: type,
        confJson: confJsonStr
      };
      if (formId) {
        formData.id = formId;
        updateSetting(formData).then(response => {
          this.$modal.msgSuccess("修改成功");
          this.open = false;
          this.getList();
        });
      } else {
        addSetting(formData).then(response => {
          this.$modal.msgSuccess("新增成功");
          this.open = false;
          this.getList();
        });
      }
    },
  }
};
</script>

<style>
.avatar-uploader .el-upload {
  border: 1px dashed #d9d9d9;
  border-radius: 6px;
  cursor: pointer;
  position: relative;
  overflow: hidden;
}
.avatar-uploader .el-upload:hover {
  border-color: #409EFF;
}
.avatar-uploader-icon {
  font-size: 28px;
  color: #8c939d;
  width: 178px;
  height: 178px;
  line-height: 178px;
  text-align: center;
}
.avatar {
  width: 178px;
  height: 178px;
  display: block;
}
</style>
