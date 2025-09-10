<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="员工ID" prop="userId">
        <el-input
          v-model="queryParams.userId"
          placeholder="请输入员工ID"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="员工" prop="userName">
        <el-input
          v-model="queryParams.userName"
          placeholder="请输入员工"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="工作ID" prop="workId">
        <el-input
          v-model="queryParams.workId"
          placeholder="请输入工作ID"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="员工" prop="workName">
        <el-input
          v-model="queryParams.workName"
          placeholder="请输入员工"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="工种ID" prop="typeId">
        <el-input
          v-model="queryParams.typeId"
          placeholder="请输入工种ID"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="工种" prop="typeName">
        <el-input
          v-model="queryParams.typeName"
          placeholder="请输入工种"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="目标时效" prop="targetDffi">
        <el-input
          v-model="queryParams.targetDffi"
          placeholder="请输入目标时效"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="工作时效" prop="workEffi">
        <el-input
          v-model="queryParams.workEffi"
          placeholder="请输入工作时效"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="工作时间差" prop="workDiff">
        <el-input
          v-model="queryParams.workDiff"
          placeholder="请输入工作时间差"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="总行程" prop="sumRoute">
        <el-input
          v-model="queryParams.sumRoute"
          placeholder="请输入总行程"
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
          v-hasPermi="['effi:count_device:add']"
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
          v-hasPermi="['effi:count_device:edit']"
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
          v-hasPermi="['effi:count_device:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['effi:count_device:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="count_deviceList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="ID" align="center" prop="id" />
      <el-table-column label="员工ID" align="center" prop="userId" />
      <el-table-column label="员工" align="center" prop="userName" />
      <el-table-column label="工作ID" align="center" prop="workId" />
      <el-table-column label="员工" align="center" prop="workName" />
      <el-table-column label="工种ID" align="center" prop="typeId" />
      <el-table-column label="工种" align="center" prop="typeName" />
      <el-table-column label="围栏记录" align="center" prop="alarmId" />
      <el-table-column label="目标时效" align="center" prop="targetDffi" />
      <el-table-column label="工作时效" align="center" prop="workEffi" />
      <el-table-column label="工作时间差" align="center" prop="workDiff" />
      <el-table-column label="总行程" align="center" prop="sumRoute" />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['effi:count_device:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['effi:count_device:remove']"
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

    <!-- 添加或修改员工角度对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="800px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="120px">

        <el-form-item label="员工ID" prop="userId">
          <el-input v-model="form.userId" placeholder="请输入员工ID" />
        </el-form-item>

        <el-form-item label="员工" prop="userName">
          <el-input v-model="form.userName" placeholder="请输入员工" />
        </el-form-item>

        <el-form-item label="工作ID" prop="workId">
          <el-input v-model="form.workId" placeholder="请输入工作ID" />
        </el-form-item>

        <el-form-item label="员工" prop="workName">
          <el-input v-model="form.workName" placeholder="请输入员工" />
        </el-form-item>

        <el-form-item label="工种ID" prop="typeId">
          <el-input v-model="form.typeId" placeholder="请输入工种ID" />
        </el-form-item>

        <el-form-item label="工种" prop="typeName">
          <el-input v-model="form.typeName" placeholder="请输入工种" />
        </el-form-item>

        <el-form-item label="围栏记录" prop="alarmId">
          <el-input v-model="form.alarmId" type="textarea" placeholder="请输入内容" />
        </el-form-item>

        <el-form-item label="目标时效" prop="targetDffi">
          <el-input v-model="form.targetDffi" placeholder="请输入目标时效" />
        </el-form-item>

        <el-form-item label="工作时效" prop="workEffi">
          <el-input v-model="form.workEffi" placeholder="请输入工作时效" />
        </el-form-item>

        <el-form-item label="工作时间差" prop="workDiff">
          <el-input v-model="form.workDiff" placeholder="请输入工作时间差" />
        </el-form-item>

        <el-form-item label="总行程" prop="sumRoute">
          <el-input v-model="form.sumRoute" placeholder="请输入总行程" />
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
import { listCount_device, getCount_device, delCount_device, addCount_device, updateCount_device  } from "@/api/effi/count_device";

export default {
  name: "Count_device",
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
      // 员工角度表格数据
      count_deviceList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,

      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        userId: null,
        userName: null,
        workId: null,
        workName: null,
        typeId: null,
        typeName: null,
        alarmId: null,
        targetDffi: null,
        workEffi: null,
        workDiff: null,
        sumRoute: null,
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
  },
  methods: {
    /** 查询员工角度列表 */
    getList() {
      this.loading = true;
      listCount_device(this.queryParams).then(response => {
        this.count_deviceList = response.rows;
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
        userId: null,
        userName: null,
        workId: null,
        workName: null,
        typeId: null,
        typeName: null,
        alarmId: null,
        targetDffi: null,
        workEffi: null,
        workDiff: null,
        sumRoute: null,
        createBy: null,
        createTime: null,
        updateBy: null,
        updateTime: null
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
      this.title = "添加员工角度";
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const id = row.id || this.ids
      getCount_device(id).then(response => {
        this.form = response.data;
        this.open = true;
        this.title = "修改员工角度";
      });
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.id != null) {
            updateCount_device(this.form).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addCount_device(this.form).then(response => {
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
      this.$modal.confirm('是否确认删除员工角度编号为"' + ids + '"的数据项？').then(function() {
        return delCount_device(ids);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('effi/count_device/export', {
        ...this.queryParams
      }, `count_device_${new Date().getTime()}.xlsx`)
    }
  }
};
</script>
