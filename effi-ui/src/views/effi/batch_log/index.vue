<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="模块名称" prop="moduleName">
        <el-input
          v-model="queryParams.moduleName"
          placeholder="请输入模块名称"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="目标表名" prop="targetTable">
        <el-input
          v-model="queryParams.targetTable"
          placeholder="请输入目标表名"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="批量操作类型" prop="operationType">
        <el-select v-model="queryParams.operationType" placeholder="请选择批量操作类型" clearable>
          <el-option
            v-for="dict in dict.type.effi_operation_type"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="创建时间" prop="createTime">
        <el-date-picker clearable
                        v-model="queryParams.createTime"
                        type="date"
                        value-format="yyyy-MM-dd"
                        placeholder="请选择创建时间">
        </el-date-picker>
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
          v-hasPermi="['effi:batch_log:add']"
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
          v-hasPermi="['effi:batch_log:edit']"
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
          v-hasPermi="['effi:batch_log:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['effi:batch_log:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="batch_logList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="操作id" align="center" prop="operationNo" />
      <el-table-column label="模块名称" align="center" prop="moduleName" />
      <el-table-column label="目标表名" align="center" prop="targetTable" />
      <el-table-column label="批量操作类型" align="center" prop="operationType">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.effi_operation_type" :value="scope.row.operationType"/>
        </template>
      </el-table-column>
      <el-table-column label="本次操作记录数" align="center" prop="totalCount" />
      <el-table-column label="成功处理记录数" align="center" prop="successCount" />
      <el-table-column label="失败处理记录数" align="center" prop="failCount" />
      <el-table-column label="创建时间" align="center" prop="createTime" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.createTime, '{y}-{m}-{d} {hh}:{MM}:{ss}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['effi:batch_log:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['effi:batch_log:remove']"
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

    <!-- 添加或修改批量操作记录对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="800px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="120px">

        <el-form-item label="${comment}" prop="id">
          <el-input v-model="form.id" placeholder="请输入${comment}" />
        </el-form-item>

        <el-form-item label="模块名称" prop="moduleName">
          <el-input v-model="form.moduleName" placeholder="请输入模块名称" />
        </el-form-item>

        <el-form-item label="目标表名" prop="targetTable">
          <el-input v-model="form.targetTable" placeholder="请输入目标表名" />
        </el-form-item>

        <el-form-item label="批量操作类型" prop="operationType">
          <el-select v-model="form.operationType" placeholder="请选择批量操作类型">
            <el-option
              v-for="dict in dict.type.effi_operation_type"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>

        <el-form-item label="本次操作记录数" prop="totalCount">
          <el-input v-model="form.totalCount" placeholder="请输入本次操作记录数" />
        </el-form-item>

        <el-form-item label="成功处理记录数" prop="successCount">
          <el-input v-model="form.successCount" placeholder="请输入成功处理记录数" />
        </el-form-item>

        <el-form-item label="失败处理记录数" prop="failCount">
          <el-input v-model="form.failCount" placeholder="请输入失败处理记录数" />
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
import { listBatch_log, getBatch_log, delBatch_log, addBatch_log, updateBatch_log  } from "@/api/effi/batch_log";

export default {
  name: "Batch_log",
  dicts: ['effi_operation_type'],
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
      // 批量操作记录表格数据
      batch_logList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,

      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        moduleName: null,
        targetTable: null,
        operationType: null,
        createTime: null
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        id: [
          { required: true, message: "$comment不能为空", trigger: "blur" }
        ],
        moduleName: [
          { required: true, message: "模块名称不能为空", trigger: "blur" }
        ],
        targetTable: [
          { required: true, message: "目标表名不能为空", trigger: "blur" }
        ],
        operationType: [
          { required: true, message: "批量操作类型不能为空", trigger: "change" }
        ],
      }
    };
  },
  created() {
    this.getList();
  },
  methods: {
    /** 查询批量操作记录列表 */
    getList() {
      this.loading = true;
      listBatch_log(this.queryParams).then(response => {
        this.batch_logList = response.rows;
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
        operationNo: null,
        moduleName: null,
        targetTable: null,
        operationType: null,
        totalCount: null,
        successCount: null,
        failCount: null,
        createTime: null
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
      this.ids = selection.map(item => item.operationNo)
      this.single = selection.length!==1
      this.multiple = !selection.length
    },
    /** 新增按钮操作 */
    handleAdd() {
      this.reset();
      this.open = true;
      this.title = "添加批量操作记录";
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const operationNo = row.operationNo || this.ids
      getBatch_log(operationNo).then(response => {
        this.form = response.data;
        this.open = true;
        this.title = "修改批量操作记录";
      });
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.operationNo != null) {
            updateBatch_log(this.form).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addBatch_log(this.form).then(response => {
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
      const operationNos = row.operationNo || this.ids;
      this.$modal.confirm('是否确认删除批量操作记录编号为"' + operationNos + '"的数据项？').then(function() {
        return delBatch_log(operationNos);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('effi/batch_log/export', {
        ...this.queryParams
      }, `batch_log_${new Date().getTime()}.xlsx`)
    }
  }
};
</script>
