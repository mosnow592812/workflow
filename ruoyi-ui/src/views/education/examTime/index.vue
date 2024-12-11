<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="108px">
      <el-form-item label="科目ID" prop="subjectId">
        <el-select v-model="queryParams.subjectId" placeholder="请选择科目ID">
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
      <el-form-item label="报名时间" prop="regTime">
        <el-date-picker clearable
          v-model="queryParams.regTime"
          type="date"
          value-format="yyyy-MM-dd"
          placeholder="请选择报名时间">
        </el-date-picker>
      </el-form-item>
      <el-form-item label="打印准考证" prop="printTime">
        <el-date-picker clearable
          v-model="queryParams.printTime"
          type="date"
          value-format="yyyy-MM-dd"
          placeholder="请选择打印准考证时间">
        </el-date-picker>
      </el-form-item>
      <el-form-item label="考试时间" prop="examTime">
        <el-date-picker clearable
          v-model="queryParams.examTime"
          type="date"
          value-format="yyyy-MM-dd"
          placeholder="请选择考试时间">
        </el-date-picker>
      </el-form-item>
      <el-form-item label="考试地区" prop="region">
        <el-input
          v-model="queryParams.region"
          placeholder="请输入考试地区"
          clearable
          @keyup.enter.native="handleQuery"
        />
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
          v-hasPermi="['education:examTime:add']"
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
          v-hasPermi="['education:examTime:edit']"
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
          v-hasPermi="['education:examTime:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['education:examTime:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="examTimeList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="" align="center" prop="id" />
      <el-table-column label="科目标题" align="center" prop="subjectTitle" />
      <el-table-column label="报名时间" align="center" prop="regTime" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.regTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="打印准考证时间" align="center" prop="printTime" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.printTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="考试时间" align="center" prop="examTime" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.examTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="考试地区" align="center" prop="region" />
      <el-table-column label="备注" align="center" prop="remark" />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['education:examTime:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['education:examTime:remove']"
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

    <!-- 添加或修改考试时间对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="800px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="120px">
        <el-form-item label="科目ID" prop="subjectId">
          <el-select v-model="form.subjectId" placeholder="请选择科目ID" >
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
        <el-form-item label="报名时间" prop="regTime">
          <el-date-picker clearable
            v-model="form.regTime"
            type="date"
            value-format="yyyy-MM-dd"
            placeholder="请选择报名时间">
          </el-date-picker>
        </el-form-item>
        <el-form-item label="打印准考证时间" prop="printTime">
          <el-date-picker clearable
            v-model="form.printTime"
            type="date"
            value-format="yyyy-MM-dd"
            placeholder="请选择打印准考证时间">
          </el-date-picker>
        </el-form-item>
        <el-form-item label="考试时间" prop="examTime">
          <el-date-picker clearable
            v-model="form.examTime"
            type="date"
            value-format="yyyy-MM-dd"
            placeholder="请选择考试时间">
          </el-date-picker>
        </el-form-item>
        <el-form-item label="考试地区" prop="region">
          <el-input v-model="form.region" placeholder="请输入考试地区" />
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
import { listExamTime, getExamTime, delExamTime, addExamTime, updateExamTime, getExamTimeedu_subject_mojor  } from "@/api/education/examTime";

export default {
  name: "ExamTime",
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
      // 考试时间表格数据
      examTimeList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
          edu_subject_mojor: [], // 科目ID
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        subjectId: null,
        regTime: null,
        printTime: null,
        examTime: null,
        region: null,
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        subjectId: [
          { required: true, message: "科目ID不能为空", trigger: "change" }
        ],
        regTime: [
          { required: true, message: "报名时间不能为空", trigger: "blur" }
        ],
        printTime: [
          { required: true, message: "打印准考证时间不能为空", trigger: "blur" }
        ],
        examTime: [
          { required: true, message: "考试时间不能为空", trigger: "blur" }
        ],
        region: [
          { required: true, message: "考试地区不能为空", trigger: "blur" }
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
  },
  methods: {
    /** 查询考试时间列表 */
    getList() {
      this.loading = true;
      listExamTime(this.queryParams).then(response => {
        this.examTimeList = response.rows;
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
        regTime: null,
        printTime: null,
        examTime: null,
        region: null,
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
      this.title = "添加考试时间";
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const id = row.id || this.ids
      getExamTime(id).then(response => {
        this.form = response.data;
        this.open = true;
        this.title = "修改考试时间";
      });
    },
    getedu_subject_mojorList() {
      getExamTimeedu_subject_mojor().then(response => {
        let allData = response.data;
        let levelArr = allData.filter(item => item.type == 'level');
        levelArr.forEach(item =>{
          item.options = allData.filter(aa => aa.pid == item.id);
        });
        this.edu_subject_mojor = levelArr;
      });
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.id != null) {
            updateExamTime(this.form).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addExamTime(this.form).then(response => {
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
      this.$modal.confirm('是否确认删除考试时间编号为"' + ids + '"的数据项？').then(function() {
        return delExamTime(ids);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('education/examTime/export', {
        ...this.queryParams
      }, `examTime_${new Date().getTime()}.xlsx`)
    }
  }
};
</script>
