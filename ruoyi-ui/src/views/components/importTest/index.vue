<template>
  <el-dialog :title="title" :visible.sync="open" :close-on-press-escape="false" fullscreen="true" height="100%" width="100%;" top="0" append-to-body>

    <!-- review题数据 -->
    <div v-if="step == 2">
      <el-row>
        <el-col :span="8" style="border-right: 1px solid #ccc;padding-right: 10px;">
          <el-tree :data="importView.treeNode" :default-expand-all="true" :props="defaultProps" @node-click="()=>{}">
            <span slot-scope="{data}" :class="data.exist">
              {{data.label}}
            </span>
          </el-tree>
        </el-col>
        <el-col :span="14"style="padding-left: 10px;text-align: center">
          <h2 :style="{color: importView.noHasC1Num+importView.noHasC2Num+importView.noHasC3Num>0 ?'#67C23A':'#303133' }">导入题库中有新增{{importView.noHasC1Num}}章，{{ importView.noHasC2Num }}节，{{ importView.noHasC3Num }}个知识点</h2>
          <h2 :style="{color: importView.repeatNum>0?'#F56C6C':'#303133' }">{{ importView.allQNum }}道题，审核出 {{ importView.repeatNum }} 题重复</h2>
          <br/>
          <el-button @click="prevHandle()">重新导入</el-button>
          <el-button @click="confirmImport(1)" type="primary">跳过继续导入</el-button>
          <el-button @click="confirmImport(2)" type="success">替换导入</el-button>
          <el-button @click="confirmImport(3)" type="info">确认导入</el-button>
          <br/>
        </el-col>
      </el-row>


    </div>

    <!-- 上传文件解析 -->
    <div v-show="step == 1">
      <el-form ref="form" :model="form" :rules="rules" class="question-test-dialog" label-width="140px">
        <el-form-item label="科目" prop="subjectId">
          <el-select v-model="form.subjectId" placeholder="请选择科目">
            <el-option-group
              v-for="group in edu_subject_mojor"
              :key="group.title"
              :label="group.title">
              <el-option
                v-for="item in group.options"
                :key="item.id"
                :label="item.title"
                :value="item.id">
              </el-option>
            </el-option-group>
          </el-select>
        </el-form-item>

        <el-form-item label="试题来源类型" prop="fromType">
          <el-radio-group v-model="form.fromType">
            <el-radio
              v-for="dict in dict.type.edu_question_from"
              :key="dict.value"
              :label="dict.value"
            >{{ dict.label }}
            </el-radio>
          </el-radio-group>
        </el-form-item>

        <el-form-item label="题库文件" prop="uploadFile">
          <el-upload
            class="upload-demo"
            ref="upload"
            :action="importUrl"
            :data="form"
            accept="application/vnd.openxmlformats-officedocument.wordprocessingml.document, application/msword"
            :headers="headers"
            :on-success="handleUploadSuccess"
            :on-error="handleUploadError"
            :on-remove="handleRemove"
            :multiple="false"
            :on-change="changeFile"
            :auto-upload="false">
            <el-button slot="trigger" size="small" type="primary">选取文件</el-button>
            <div slot="tip" class="el-upload__tip">只能上传doc/docx文件，且不超过10Mkb</div>
          </el-upload>
        </el-form-item>
      </el-form>
    </div>
    <div slot="footer" class="dialog-footer" v-show="step == 1">
      <el-button type="primary" @click="submitForm">上 传</el-button>
      <el-button @click="cancel">取 消</el-button>
    </div>

  </el-dialog>
</template>

<script>
import {getQuestionTestedu_subject_mojor} from "@/api/education/questionTest";
import {getToken} from "@/utils/auth";

export default {
  name: 'ImportTest',
  data() {
    return {
      step: 1, // 1 2
      importUrl: process.env.VUE_APP_BASE_API + '/education/import/test',
      headers: {
        Authorization: "Bearer " + getToken()
      },
      open: false,
      title: '导入试题',
      form: {
        subjectId: '',
        uploadFile: [],
        importType: 0,
      },
      fileList: [],
      edu_subject_mojor: [],
      rules: {
        subjectId: [
          {required: true, message: "科目不能为空", trigger: "blur"}
        ],
        fromType: [
          {required: true, message: "试题来源不能为空", trigger: "blur"}
        ],
        uploadFile: [
          {required: true, message: "试文件不能为空", trigger: "blur"}
        ],

      },
      importView: {
        allQNum: 0,
        noHasC1Num: 0,
        noHasC2Num: 0,
        noHasC3Num: 0,
        repeatNum: 0,
        treeNode: [{
          label: '一级 1',
          children: [{
            label: '二级 1-1',
            children: [{
              label: '三级 1-1-1'
            }]
          }]
        }]
      },
      defaultProps: {
        children: 'children',
        label: 'label'
      }
    };
  },
  dicts: ['edu_question_from', 'edu_question_type'],
  created() {
    this.getedu_subject_mojorList();
  },
  methods: {
    confirmImport(type){
      this.form.importType = type;
      this.submitUpload();
    },
    prevHandle(){
      this.step = 1;
    },
    // 取消按钮
    submitUpload() {
      // 显示正在上传解析
      this.$refs.upload.data = this.form;
      this.$refs.upload.submit();
    },
    changeFile(file, fileList) {
      if (fileList.length > 1) {
        fileList.shift();
      }
      this.form.uploadFile = 'yes';
    },
    handleRemove(file, fileList) {
      this.form.uploadFile = null;
    },
    handleUploadSuccess(res, file, fileList) {
      if (res.code == 200) {
        // 获取上传内容，显示 上传数据重复和新增数据
        if(this.step == 1) {
          this.step = 2;
          this.importView = res.importView;
          this.$refs["upload"].clearFiles()
          this.$nextTick(() => {
            // 再导入
            this.$refs.upload.handleStart(fileList[0].raw);
          })
        } else {
          this.step = 1;
          this.open = false;
          this.importType = 0;
          this.importView = {
            allQNum: 0,
            noHasC1Num: 0,
            noHasC2Num: 0,
            noHasC3Num: 0,
            repeatNum: 0,
            treeNode: []
          };
          this.reset();
          this.$message.success("试题导入成功");
        }
      } else {
        this.$message.error("文件上传失败");
      }
    },
    handleUploadError(res) {
      this.$message.error("文件解析失败");
    },
    cancel() {
      this.open = false;
      this.reset();
    },
    submitForm() {
      console.log(JSON.stringify(this.form));
      this.$refs["form"].validate(valid => {
        if (valid) {
          this.submitUpload();
        }
      });
    },
    reset() {
      this.form = {
        subjectId: null,
      };
      this.resetForm("form");
      this.$refs.upload.clearFiles();
    },
    getedu_subject_mojorList() {
      getQuestionTestedu_subject_mojor().then(response => {
        let allData = response.data;
        let levelArr = allData.filter(item => item.type == 'level');
        levelArr.forEach(item => {
          item.options = allData.filter(aa => aa.pid == item.id);
        });
        this.edu_subject_mojor = levelArr;
      });
    },
  }
};
</script>

<style>
.exist {
  color:#F56C6C;
}
.add {
  color: #67C23A;
}
</style>
