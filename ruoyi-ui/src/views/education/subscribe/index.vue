<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="科目ID" prop="subjectId">
        <el-select v-model="queryParams.subjectId" placeholder="请选择科目ID">
          <el-option
              v-for="dict in edu_subject_mojor"
              :key="dict.id"
              :label="dict.title"
              :value="dict.id"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="会员ID" prop="memberId">
        <el-select v-model="queryParams.memberId" placeholder="请选择会员ID">
          <el-option
              v-for="dict in edu_member"
              :key="dict.id"
              :label="dict.real_name"
              :value="dict.id"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="考试时间" prop="timeId">
        <el-select v-model="queryParams.timeId" placeholder="请选择考试时间">
          <el-option
              v-for="dict in edu_exam_time"
              :key="dict.id"
              :label="dict.reg_time"
              :value="dict.id"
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
          v-hasPermi="['education:subscribe:add']"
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
          v-hasPermi="['education:subscribe:edit']"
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
          v-hasPermi="['education:subscribe:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['education:subscribe:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="subscribeList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="id" align="center" prop="id" />
      <el-table-column label="科目ID" align="center" prop="subjectId" />
      <el-table-column label="科目标题" align="center" prop="subjectTitle" />
      <el-table-column label="会员ID" align="center" prop="memberId" />
      <el-table-column label="姓名" align="center" prop="realName" />
      <el-table-column label="考试时间" align="center" prop="timeId" />
      <el-table-column label="报名时间" align="center" prop="regTime" />
      <el-table-column label="打印准考证时间" align="center" prop="printTime" />
      <el-table-column label="考试时间" align="center" prop="examTime" />
      <el-table-column label="备注" align="center" prop="remark" />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['education:subscribe:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['education:subscribe:remove']"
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

    <!-- 添加或修改考试时间订阅对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="500px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="80px">
        <el-form-item label="科目ID" prop="subjectId">
          <el-select v-model="form.subjectId" placeholder="请选择科目ID" >
            <el-option
                v-for="dict in edu_subject_mojor"
                :key="dict.id"
                :label="dict.title"
                :value="dict.id"
            />
          </el-select>
        </el-form-item>
        <el-form-item label="会员ID" prop="memberId">
          <el-select v-model="form.memberId" placeholder="请选择会员ID" >
            <el-option
                v-for="dict in edu_member"
                :key="dict.id"
                :label="dict.real_name"
                :value="dict.id"
            />
          </el-select>
        </el-form-item>
        <el-form-item label="考试时间" prop="timeId">
          <el-select v-model="form.timeId" placeholder="请选择考试时间" >
            <el-option
                v-for="dict in edu_exam_time"
                :key="dict.id"
                :label="dict.reg_time"
                :value="dict.id"
            />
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
import { listSubscribe, getSubscribe, delSubscribe, addSubscribe, updateSubscribe, getSubscribeedu_subject_mojor, getSubscribeedu_member, getSubscribeedu_exam_time  } from "@/api/education/subscribe";

export default {
  name: "Subscribe",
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
      // 考试时间订阅表格数据
      subscribeList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
                  edu_subject_mojor: [], // 科目ID
      edu_member: [], // 会员ID
      edu_exam_time: [], // 考试时间
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        subjectId: null,
        memberId: null,
        timeId: null,
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
      }
    };
  },
  created() {
    this.getList();
    this.getedu_subject_mojorList();
    this.getedu_memberList();
    this.getedu_exam_timeList();
  },
  methods: {
    /** 查询考试时间订阅列表 */
    getList() {
      this.loading = true;
      listSubscribe(this.queryParams).then(response => {
        this.subscribeList = response.rows;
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
        memberId: null,
        timeId: null,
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
      this.title = "添加考试时间订阅";
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const id = row.id || this.ids
      getSubscribe(id).then(response => {
        this.form = response.data;
        this.open = true;
        this.title = "修改考试时间订阅";
      });
    },
    getedu_subject_mojorList() {
      getSubscribeedu_subject_mojor().then(response => {
        this.edu_subject_mojor = response.data;
      });
    },
    getedu_memberList() {
      getSubscribeedu_member().then(response => {
        this.edu_member = response.data;
      });
    },
    getedu_exam_timeList() {
      getSubscribeedu_exam_time().then(response => {
        this.edu_exam_time = response.data;
      });
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.id != null) {
            updateSubscribe(this.form).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addSubscribe(this.form).then(response => {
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
      this.$modal.confirm('是否确认删除考试时间订阅编号为"' + ids + '"的数据项？').then(function() {
        return delSubscribe(ids);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('education/subscribe/export', {
        ...this.queryParams
      }, `subscribe_${new Date().getTime()}.xlsx`)
    }
  }
};
</script>
