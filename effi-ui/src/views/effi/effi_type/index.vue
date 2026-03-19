<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="80px">
      <el-form-item label="工种名称" prop="title">
        <el-input
          v-model="queryParams.title"
          placeholder="请输入工种名称"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="项目筛选" prop="deptId">
        <el-select
          v-model="queryParams.deptId"
          placeholder="请选择项目"
          clearable
          filterable
          @change="handleQuery"
          style="width:180px"
        >
          <el-option
            v-for="item in projectDeptOptions"
            :key="item.deptId"
            :label="item.deptName"
            :value="item.deptId"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="单位时效" prop="effic">
        <el-input
          v-model="queryParams.effic"
          placeholder="请输入单位时效"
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
          v-hasPermi="['effi:effi_type:add']"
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
          v-hasPermi="['effi:effi_type:edit']"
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
          v-hasPermi="['effi:effi_type:remove']"
        >删除</el-button>
      </el-col>
      <!-- <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['effi:effi_type:export']"
        >导出</el-button>
      </el-col> -->
      <el-col :span="1.5">
        <el-button
          type="info"
          plain
          icon="el-icon-connection"
          size="mini"
          :disabled="single"
          @click="handleRelation"
        >关联管理</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="effi_typeList" @selection-change="handleSelectionChange">
      <!-- <el-table-column type="selection" width="55" align="center" /> -->
      <!-- <el-table-column label="ID" align="center" prop="id" /> -->
      <el-table-column label="编号" type="index" align="center"/>
      <el-table-column label="工种名称" align="center" prop="title" />
      <el-table-column label="工种职责" align="center" prop="job" />
      <!-- <el-table-column label="单位时效(㎡/h)" align="center" prop="effic" /> -->
      <!-- <el-table-column label="时效说明" align="center" prop="efficRemark" /> -->
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width" width="200">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['effi:effi_type:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-connection"
            @click="handleRelation(scope.row)"
          >关联</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['effi:effi_type:remove']"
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

    <!-- 添加或修改工种类型对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="500px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="120px">

        <el-form-item label="工种名称" prop="title">
          <el-input v-model="form.title" placeholder="请输入工种名称" />
        </el-form-item>

        <el-form-item label="工种职责" prop="job">
          <el-input v-model="form.job" type="textarea" placeholder="请输入内容" />
        </el-form-item>

        <el-form-item label="单位时效(m³/h)" prop="effic">
          <el-input  v-model="form.effic" placeholder="请输入单位时效" />
        </el-form-item>

        <el-form-item label="时效说明" prop="efficRemark">
          <el-input v-model="form.efficRemark" type="textarea" placeholder="请输入内容" />
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>

    <!-- 工种关联管理对话框 -->
    <type-relation-dialog ref="relationDialog" @success="handleRelationSuccess" />
  </div>
</template>
<script>
import { listEffi_type, getEffi_type, delEffi_type, addEffi_type, updateEffi_type, getProjectDepts } from "@/api/effi/effi_type";
import TypeRelationDialog from "@/components/TypeRelationDialog";

export default {
  name: "Effi_type",
  components: {
    TypeRelationDialog
  },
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
      // 工种类型表格数据
      effi_typeList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      // 项目部门选项
      projectDeptOptions: [],
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        title: null,
        job: null,
        effic: null,
        efficRemark: null,
        deptId: null,
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        updateTime: [
          { required: true, message: "更新时间不能为空", trigger: "blur" }
        ]
      }
    };
  },
  created() {
    this.getList();
    this.loadProjectDepts();
  },
  methods: {
    /** 查询工种类型列表 */
    getList() {
      this.loading = true;
      console.log('=== 工种查询参数 ===', JSON.stringify(this.queryParams));
      listEffi_type(this.queryParams).then(response => {
        console.log('=== 查询结果 ===', response);
        this.effi_typeList = response.rows;
        this.total = response.total;
        this.loading = false;
      });
    },
    /** 加载项目部门选项 */
    loadProjectDepts() {
      getProjectDepts().then(response => {
        this.projectDeptOptions = response.data || [];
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
        title: null,
        job: null,
        effic: null,
        efficRemark: null,
        createTime: null,
        updateTime: null
      };
      this.resetForm("form");
    },
    /** 搜索按钮操作 */
    handleQuery() {
      console.log('搜索按钮点击，当前参数:', this.queryParams);
      this.queryParams.pageNum = 1;
      this.getList();
    },
    /** 重置按钮操作 */
    resetQuery() {
      // 明确重置所有查询参数
      this.queryParams.deptId = null;
      this.queryParams.title = null;
      this.queryParams.effic = null;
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
      this.title = "添加工种类型";
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const id = row.id || this.ids
      getEffi_type(id).then(response => {
        this.form = response.data;
        this.open = true;
        this.title = "修改工种类型";
      });
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.id != null) {
            updateEffi_type(this.form).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addEffi_type(this.form).then(response => {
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
      this.$modal.confirm('是否确认删除工种类型编号为"' + ids + '"的数据项？').then(function() {
        return delEffi_type(ids);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('effi/effi_type/export', {
        ...this.queryParams
      }, `effi_type_${new Date().getTime()}.xlsx`)
    },
    /** 工种关联管理 */
    handleRelation(row) {
      const typeId = row.id || this.ids[0];
      const typeInfo = row.id ? row : this.effi_typeList.find(item => item.id === typeId);

      // 使用简单的提示说明
      this.$message.info({
        message: '该功能用于在任务和工作模块中筛选和关联工种。请在任务/工作编辑页面中使用工种筛选功能。',
        duration: 5000
      });

      // 如果需要独立的关联管理界面，可以打开关联对话框
      // this.$refs.relationDialog.open('type', typeId, typeInfo.title);
    },
    /** 关联成功回调 */
    handleRelationSuccess() {
      this.$modal.msgSuccess("关联成功");
      this.getList();
    }
  }
};
</script>
