<template>
  <div class="app-container question-test">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="100px">
      <el-form-item label="科目" prop="subjectId">
        <el-select v-model="queryParams.subjectId" placeholder="请选择科目" @change="(subjectId)=>{this.querySubjectChapterChange(subjectId, 0,'queryParams', 0)}" clearable>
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
      <el-form-item label="科目章" prop="chapterId1">
        <el-select v-model="queryParams.chapterId1" placeholder="请选择科目章" @change="(pid)=>{this.querySubjectChapterChange(this.queryParams.subjectId, pid, 'queryParams', 1)}" clearable>
          <el-option
              v-for="dict in queryChapterOption1"
              :key="dict.id"
              :label="dict.title"
              :value="dict.id"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="科目章节" prop="chapterId2">
        <el-select v-model="queryParams.chapterId2" placeholder="请选择科目章节" @change="(pid)=>{this.querySubjectChapterChange(this.queryParams.subjectId, pid, 'queryParams', 2)}" clearable>
          <el-option
              v-for="dict in queryChapterOption2"
              :key="dict.id"
              :label="dict.title"
              :value="dict.id"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="科目知识点" prop="chapterId3">
        <el-select v-model="queryParams.chapterId3" placeholder="请选择科目知识点" clearable>
          <el-option
              v-for="dict in queryChapterOption3"
              :key="dict.id"
              :label="dict.title"
              :value="dict.id"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="试题类型" prop="type">
        <el-select v-model="queryParams.type" placeholder="请选择试题类型" clearable>
          <el-option
            v-for="dict in dict.type.edu_question_type"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="试题来源类型" prop="fromType">
        <el-select v-model="queryParams.fromType" placeholder="请选择试题来源类型" clearable>
          <el-option
            v-for="dict in dict.type.edu_question_from"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="试题难度" prop="difficulty">
        <el-select v-model="queryParams.difficulty" placeholder="请选择试题难度" clearable>
          <el-option
            v-for="dict in dict.type.edu_question_difficulty"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="primary"
          plain
          icon="el-icon-plus"
          size="mini"
          @click="handleAdd"
          v-hasPermi="['education:questionTest:add']"
        >新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="el-icon-edit"
          size="mini"
          :disabled="single"
          @click="handleUpdate"
          v-hasPermi="['education:questionTest:edit']"
        >修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="el-icon-delete"
          size="mini"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['education:questionTest:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="info"
          plain
          icon="el-icon-upload2"
          size="mini"
          @click="handleImport"
          v-hasPermi="['system:user:import']"
        >导入</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['education:questionTest:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="questionTestList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="45" />
      <el-table-column label="id" prop="id" width="54"/>
      <el-table-column label="科目标题" prop="subjectTitle" />
      <el-table-column label="章名称" prop="chapterTitle1" />
      <el-table-column label="节名称" prop="chapterTitle2" />
      <el-table-column label="知识点" prop="chapterTitle3" />
      <el-table-column label="题干" prop="content" width="320">
        <template slot-scope="scope">
          <div style="text-align: left;">
            {{scope.row.content}}
          </div>
        </template>
      </el-table-column>
      <el-table-column label="类型" prop="type" width="80">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.edu_question_type" :value="scope.row.type"/>
        </template>
      </el-table-column>
      <el-table-column label="来源类型" prop="fromType">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.edu_question_from" :value="scope.row.fromType"/>
        </template>
      </el-table-column>
      <el-table-column label="难度" align="center" prop="difficulty" width="58">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.edu_question_difficulty" :value="scope.row.difficulty"/>
        </template>
      </el-table-column>
      <el-table-column label="备注" prop="remark" />
      <el-table-column label="操作" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['education:questionTest:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['education:questionTest:remove']"
          >删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <pagination
      v-show="total>0"
      :total="total"
      :page.sync="queryParams.pageNum"
      :limit.sync="queryParams.pageSize"
      @pagination="getList"
    />

    <!-- 添加或修改试题对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="800px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" class="question-test-dialog" label-width="100px">
        <el-row>
          <el-col :span="12">
            <el-form-item label="科目" prop="subjectId">
              <el-select v-model="form.subjectId" placeholder="请选择科目" @change="(pid)=>{this.querySubjectChapterChange(this.form.subjectId, 0, 'form', 0)}">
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
          </el-col>
          <el-col :span="12">
            <el-form-item label="科目章" prop="chapterId1">
              <el-select v-model="form.chapterId1" placeholder="请选择科目章" @change="(pid)=>{this.querySubjectChapterChange(this.form.subjectId, pid, 'form', 1)}">
                <el-option
                  v-for="dict in formChapterOption1"
                  :key="dict.id"
                  :label="dict.title"
                  :value="dict.id"
                />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>

        <el-row>
          <el-col :span="12">
            <el-form-item label="科目章节" prop="chapterId2">
              <el-select v-model="form.chapterId2" placeholder="请选择科目章节" @change="(pid)=>{this.querySubjectChapterChange(this.form.subjectId, pid, 'form', 2)}">
                <el-option
                  v-for="dict in formChapterOption2"
                  :key="dict.id"
                  :label="dict.title"
                  :value="dict.id"
                />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="科目知识点" prop="chapterId3">
              <el-select v-model="form.chapterId3" placeholder="请选择科目知识点">
                <el-option
                  v-for="dict in formChapterOption3"
                  :key="dict.id"
                  :label="dict.title"
                  :value="dict.id"
                />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>

        <el-form-item label="试题来源类型" prop="fromType">
          <el-radio-group v-model="form.fromType">
            <el-radio
              v-for="dict in dict.type.edu_question_from"
              :key="dict.value"
              :label="dict.value"
            >{{dict.label}}</el-radio>
          </el-radio-group>
        </el-form-item>

        <el-form-item label="试题类型" prop="type">
          <el-radio-group v-model="form.type" @input="quesTypeChange">
            <el-radio
              v-for="dict in dict.type.edu_question_type"
              :key="dict.value"
              :label="dict.value"
            >{{dict.label}}</el-radio>
          </el-radio-group>
        </el-form-item>


        <el-form-item label="试题题干">
          <el-input v-model="form.content" type="textarea" placeholder="请输入试题题干" />
        </el-form-item>

        <el-form-item label="答案解析" prop="analysis">
          <el-input v-model="form.analysis" type="textarea" placeholder="请输入内容" />
        </el-form-item>
        <el-form-item label="试题答案" prop="answer">
          <el-input v-model="form.answer" type="textarea" placeholder="请输入内容" />
        </el-form-item>
        <el-form-item label="答案选项" prop="options">
          <el-input v-model="form.options" type="textarea" placeholder="请输入内容" />
        </el-form-item>

        <!-- 答案选项 题类型: 单选题 radio, 多选题 multiple, 不定选题 indefinite, 判断题 judge, 主观题 subjective -->
        <template v-if="['radio', 'multiple', 'indefinite', 'judge'].indexOf(`${form.type}`) > -1">
          <el-row :gutter="24" v-for="(item, index) in form.optionsArr" :key="item.key">
            <el-col :span="16" class="option-c1">
              <el-form-item :prop="'optionsArr.'+index+'.remark'" :rules="rules.remark" :label="`选项${item.key}`" class="zeroBottomItem">
                <!-- 文字选项 -->
                <el-input v-model="form.optionsArr[index].remark"></el-input>
              </el-form-item>
            </el-col>
            <el-col :span="8" class="option-c2">
              <el-form-item>
                &nbsp;
                <el-radio v-if="['radio', 'judge'].indexOf(`${form.type}`) > -1" v-model="form.answer" :label="item.key">设为答案</el-radio>
                <el-checkbox v-if="['multiple', 'indefinite'].indexOf(`${form.type}`) > -1" v-model="form.optionsArr[index].answer" :label="item.key">设为答案</el-checkbox>
                <el-button v-if="['radio', 'multiple', 'indefinite'].indexOf(`${form.type}`) > -1" type="danger" @click="removeOption(index)" icon="el-icon-delete" size="mini">删除</el-button>
              </el-form-item>
            </el-col>
          </el-row>

          <el-row v-if="['radio', 'multiple', 'indefinite'].indexOf(`${form.type}`) > -1" :style="{marginBottom: '10px'}">
            <el-col :offset="10" :span="8">
              <el-button type="primary" @click="addOption()" icon="el-icon-plus" size="mini">添加选项</el-button>
            </el-col>
          </el-row>
        </template>

        <el-form-item label="题干材料" prop="material">
          <el-input v-model="form.material" type="textarea" placeholder="请输入内容" />
        </el-form-item>
        <el-form-item label="试题难度" prop="difficulty">
          <el-select v-model="form.difficulty" placeholder="请选择试题难度">
            <el-option
              v-for="dict in dict.type.edu_question_difficulty"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="备注">
          <el-input v-model="form.remark" type="textarea" placeholder="请输入内容" />
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>

    <import-test ref="importTest" />
  </div>
</template>
<script>
import { listQuestionTest, getQuestionTest, delQuestionTest, addQuestionTest, updateQuestionTest, getQuestionTestedu_subject_mojor, getQuestionTestedu_subject_chapter  } from "@/api/education/questionTest";
import importTest from '../../components/importTest'
const anInStr = 'ABCDEFGHIJKLMNOPQRSR';
export default {
  name: "QuestionTest",
  components: {importTest},
  dicts: ['edu_question_difficulty', 'edu_question_from', 'edu_question_type'],
  data() {
    return {
      importOpen: false,
      // 遮罩层
      loading: true,
      // 选中数组
      ids: [],
      // 非单个禁用
      single: true,
      // 非多个禁用
      multiple: true,
      // 显示搜索条件
      showSearch: true,
      // 总条数
      total: 0,
      // 试题表格数据
      questionTestList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      edu_subject_mojor: [], // 科目
      edu_subject_chapter: [], // 科目知识点
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        subjectId: null,
        chapterId1: null,
        chapterId2: null,
        chapterId3: null,
        content: null,
        type: null,
        fromType: null,
        analysis: null,
        answer: null,
        options: null,
        material: null,
      },
      queryChapterOption1:[],
      queryChapterOption2:[],
      queryChapterOption3:[],
      formChapterOption1:[],
      formChapterOption2:[],
      formChapterOption3:[],
      // 表单参数
      form: {
        optionsArr:[
          {
            key: 'A',
            remark: '',
            answer: false
          },{
            key: 'B',
            remark: '',
            answer: false
          },{
            key: 'C',
            remark: '',
            answer: false
          },{
            key: 'D',
            remark: '',
            answer: false
          }
        ]
      },
      // 表单校验
      rules: {
        subjectId: [
          { required: true, message: "科目不能为空", trigger: "blur" }
        ],
        chapterId1: [
          { required: true, message: "科目章不能为空", trigger: "blur" }
        ],
        chapterId2: [
          { required: true, message: "科目章节不能为空", trigger: "blur" }
        ],
        chapterId3: [
          { required: true, message: "科目知识点不能为空", trigger: "blur" }
        ],
        content: [
          { required: true, message: "试题题干不能为空", trigger: "blur" }
        ],
        type: [
          { required: true, message: "试题类型不能为空", trigger: "change" }
        ],
        createTime: [
          { required: true, message: "创建时间不能为空", trigger: "blur" }
        ],
        updateTime: [
          { required: true, message: "更新时间不能为空", trigger: "blur" }
        ],
        remark: [
          { required: true, message: '选项不可为空', trigger: 'blur' }
        ],
      }
      ,
      upload:{},
    };
  },
  created() {
    this.getList();
    this.getedu_subject_mojorList();
  },
  methods: {
    querySubjectChapterChange(subjectId, pid, type, level, noClear) {
      let opObj = {
        'queryParams': ['queryChapterOption1', 'queryChapterOption2', 'queryChapterOption3'],
        'form':['formChapterOption1', 'formChapterOption2', 'formChapterOption3']
      };

      let propArr = ['chapterId1', 'chapterId2', 'chapterId3'];
      if( !(subjectId === '' || pid === '')) {
        this.getedu_subject_chapterList(subjectId, pid).then(response => {
          this[opObj[type][level]] = response.data;
          if(! noClear) {
            this[type][propArr[level]] = '';
            for(let i=2; i>level; i--) {
              this[opObj[type][i]] = [];
              this[type][propArr[i]] = '';
            }
          }
        });
      } else {
        if(! noClear)
        for(let i=2; i>=level; i--) {
          this[opObj[type][i]] = [];
          this[type][propArr[i]] = '';
        }
      }
    },
    handleImport() {
      this.$refs.importTest.open = true;
    },
    quesTypeChange (type) {
      if(['radio', 'multiple', 'indefinite'].indexOf(`${type}`) > -1) {
        this.form.optionsArr = [];
        for(let i=0; i<4; i++) {
          this.form.optionsArr.push({key: anInStr[i], remark: ''});
        }
      } else if(type == 'judge') {
        this.form.optionsArr = [];
        this.form.optionsArr.push({key: 'A', remark: '对'}, {key: 'B', remark: '错'});
      }
    },
    addOption() {  // 添加答案选项
        this.form.optionsArr.push({key: `${anInStr[this.form.optionsArr.length]}`, remark: ''});
    },
    removeOption(index) {
      this.form.optionsArr.splice(index, 1);
      if(['radio', 'multiple', 'indefinite'].indexOf(`${this.form.type}`) > -1) {
        this.form.optionsArr.forEach((_, index)=>{
          this.form.optionsArr[index].key = anInStr[index];
        })
      }
    },
    /** 查询试题列表 */
    getList() {
      this.loading = true;
      listQuestionTest(this.queryParams).then(response => {
        this.questionTestList = response.rows;
        this.total = response.total;
        this.loading = false;
      });
    },
    // 取消按钮
    cancel() {
      this.open = false;
      this.reset();
    },
    // 表单重置
    reset() {
      this.form = {
        id: null,
        subjectId: null,
        chapterId1: null,
        chapterId2: null,
        chapterId3: null,
        content: null,
        type: null,
        fromType: null,
        analysis: null,
        answer: null,
        options: null,
        material: null,
        createBy: null,
        createTime: null,
        updateBy: null,
        updateTime: null,
        delFlag: null,
        remark: null,
        optionsArr: []
      };
      this.resetForm("form");
    },
    /** 搜索按钮操作 */
    handleQuery() {
      this.queryParams.pageNum = 1;
      this.getList();
    },
    /** 重置按钮操作 */
    resetQuery() {
      this.resetForm("queryForm");
      this.handleQuery();
    },
    // 多选框选中数据
    handleSelectionChange(selection) {
      this.ids = selection.map(item => item.id)
      this.single = selection.length!==1
      this.multiple = !selection.length
    },
    /** 新增按钮操作 */
    handleAdd() {
      this.reset();
      this.open = true;
      this.title = "添加试题";
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const id = row.id || this.ids
      getQuestionTest(id).then(response => {
        let qData = response.data;
        qData.optionsArr = [];
        if(qData.options) {
          try {
            qData.optionsArr = JSON.parse(qData.options);
          } catch (e) {

          }
        } else if(qData.type == 'judge'){
          qData.optionsArr = [{key: 'A', remark: '对'}, {key: 'B', remark: '错'}];
        }

        this.querySubjectChapterChange(qData.subjectId, 0, 'form', 0, true);
        this.querySubjectChapterChange(qData.subjectId, qData.chapterId1, 'form', 1, true);
        this.querySubjectChapterChange(qData.subjectId, qData.chapterId2, 'form', 2, true);

        this.form = qData;
        this.open = true;
        this.title = "修改试题";
      });
    },
    getedu_subject_mojorList() {
      getQuestionTestedu_subject_mojor().then(response => {
        let allData = response.data;
        let levelArr = allData.filter(item => item.type == 'level');
        levelArr.forEach(item =>{
          item.options = allData.filter(aa => aa.pid == item.id);
        });
        this.edu_subject_mojor = levelArr;
      });
    },
    async getedu_subject_chapterList(subId, pid) {
      return getQuestionTestedu_subject_chapter(subId, pid);
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {

          // 验证 单选或多选题必填设置答案选项
          if(['radio', 'multiple', 'indefinite'].indexOf(`${this.form.type}`) > -1) {
            let optionNoSelect = true;

            if(['multiple', 'indefinite'].indexOf(`${this.form.type}`) > -1) {
              let anArr = this.form.optionsArr.filter(item=>item.answer)
              optionNoSelect = anArr.length < 1 ? true : false;
            } else if(this.form.type == 'radio') {
              optionNoSelect = ! this.form.answer ? true : false;
            }

            if(optionNoSelect) {
              // alert
              this.$message({
                message: '请选择正确答案选项！',
                type: 'warning',
                duration: 1500,
              })
              return false;
            }
          }

          // 多选题处理
          if(['multiple', 'indefinite'].indexOf(`${this.form.type}`) > -1) {
            let answerArr = [];
            this.form.optionsArr.forEach(({key}, index)=>{
              if(this.form.optionsArr[index].answer) {
                answerArr.push(key);
              }
            });
            this.form.answer = answerArr.join('');
            this.form.options = JSON.stringify(this.form.optionsArr);
          }

          if (this.form.id != null) {
            updateQuestionTest(this.form).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addQuestionTest(this.form).then(response => {
              this.$modal.msgSuccess("新增成功");
              this.open = false;
              this.getList();
            });
          }
        }
      });
    },
    /** 删除按钮操作 */
    handleDelete(row) {
      const ids = row.id || this.ids;
      this.$modal.confirm('是否确认删除试题编号为"' + ids + '"的数据项？').then(function() {
        return delQuestionTest(ids);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('education/questionTest/export', {
        ...this.queryParams
      }, `questionTest_${new Date().getTime()}.xlsx`)
    }
  }
};
</script>

<style lang="scss">

.question-test-dialog {
  .option-c1 {
    .el-input {
      width: 100%;
    }
  }

  .option-c2 {
    .el-form-item__content {
      margin-left: 0 !important;
    }

    .el-radio, .el-checkbox {
      margin-right: 3px;
    }
  }

  .zeroBottomItem {
    margin-bottom: 0;
  }
}

</style>
