<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="科目" prop="subjectId">
        <el-select v-model="queryParams.subjectId" placeholder="请选择课程">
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
      <el-form-item label="套卷类型" prop="type">
        <el-select v-model="queryParams.type" placeholder="请选择套卷类型" clearable>
          <el-option
            v-for="dict in dict.type.edu_package_type"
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
          v-hasPermi="['education:paperPackage:add']"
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
          v-hasPermi="['education:paperPackage:edit']"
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
          v-hasPermi="['education:paperPackage:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['education:paperPackage:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="paperPackageList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="45" align="center" />
      <el-table-column label="id" align="center" prop="id" width="54" />
      <el-table-column label="课程标题" align="center" prop="subTitle" />
      <el-table-column label="套卷标题" align="center" prop="title" />
      <el-table-column label="试卷关联" align="center" prop="papertitle" />
      <el-table-column label="套卷类型" align="center" prop="type">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.edu_package_type" :value="scope.row.type"/>
        </template>
      </el-table-column>
      <el-table-column label="备注" align="center" prop="remark" />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['education:paperPackage:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['education:paperPackage:remove']"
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

    <!-- 添加或修改套卷管理对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="500px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="80px">
        <el-form-item label="课程" prop="subjectId">
          <el-select v-model="form.subjectId" placeholder="请选择课程" >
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
        <el-form-item label="套卷标题" prop="title">
          <el-input v-model="form.title" type="textarea" placeholder="请输入内容" />
        </el-form-item>
        <el-form-item label="试卷关联" prop="paperIds">
          <el-select v-model="form.paperIds" placeholder="请选择试卷关联" multiple>
            <el-option
                v-for="dict in edu_question_paper"
                :key="dict.id"
                :label="dict.title"
                :value="dict.id"
            />
          </el-select>
        </el-form-item>
        <el-form-item label="套卷类型" prop="type">
          <el-select v-model="form.type" placeholder="请选择套卷类型">
            <el-option
              v-for="dict in dict.type.edu_package_type"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="备注" prop="remark">
          <el-input v-model="form.remark" type="textarea" placeholder="请输入内容" />
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>
  </div>
</template>
                <script>
import { listPaperPackage, getPaperPackage, delPaperPackage, addPaperPackage, updatePaperPackage, getPaperPackageedu_subject_mojor, getPaperPackageedu_question_paper  } from "@/api/education/paperPackage";

export default {
  name: "PaperPackage",
  dicts: ['edu_package_type'],
  data() {
    return {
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
      // 套卷管理表格数据
      paperPackageList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
              edu_subject_mojor: [], // 课程
      edu_question_paper: [], // 试卷关联
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        subjectId: null,
        title: null,
        type: null,
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        subjectId: [
          { required: true, message: "课程不能为空", trigger: "blur" }
        ],
        title: [
          { required: true, message: "套卷标题不能为空", trigger: "blur" }
        ],
        paperIds: [
          { required: true, message: "试卷关联不能为空", trigger: "blur" }
        ],
        type: [
          { required: true, message: "套卷类型不能为空", trigger: "change" }
        ],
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
    this.getedu_subject_mojorList();
    this.getedu_question_paperList();
  },
  methods: {
    /** 查询套卷管理列表 */
    getList() {
      this.loading = true;
      listPaperPackage(this.queryParams).then(response => {
        this.paperPackageList = response.rows;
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
        title: null,
        paperIds: null,
        type: null,
        createBy: null,
        createTime: null,
        updateBy: null,
        updateTime: null,
        delFlag: null,
        remark: null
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
      this.title = "添加套卷管理";
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const id = row.id || this.ids
      getPaperPackage(id).then(response => {
        this.form = response.data;
        this.form.paperIds = this.form.paperIds?.split(",").map(function(inum){
          return+inum;
        });
        this.open = true;
        this.title = "修改套卷管理";
      });
    },
    getedu_subject_mojorList() {
      getPaperPackageedu_subject_mojor().then(response => {
        let allData = response.data;
        let levelArr = allData.filter(item => item.type == 'level');
        levelArr.forEach(item =>{
          item.options = allData.filter(aa => aa.pid == item.id);
        });
        this.edu_subject_mojor = levelArr;
      });
    },
    getedu_question_paperList() {
      getPaperPackageedu_question_paper().then(response => {
        this.edu_question_paper = response.data;
      });
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          this.form.paperIds = this.form.paperIds?.join(",");
          if (this.form.id != null) {
            updatePaperPackage(this.form).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addPaperPackage(this.form).then(response => {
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
      this.$modal.confirm('是否确认删除套卷管理编号为"' + ids + '"的数据项？').then(function() {
        return delPaperPackage(ids);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('education/paperPackage/export', {
        ...this.queryParams
      }, `paperPackage_${new Date().getTime()}.xlsx`)
    }
  }
};
</script>
