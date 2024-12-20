<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="任务ID" prop="workTaskId">
        <el-select v-model="queryParams.workTaskId" placeholder="请选择任务ID">
          <el-option
              v-for="dict in wk_work_task"
              :key="dict.id"
              :label="dict.title"
              :value="dict.id"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="指标类型" prop="type">
        <el-select v-model="queryParams.type" placeholder="请选择指标类型">
          <el-option
              v-for="(value, key, index) in typeDict"
              :key="key"
              :label="value"
              :value="key"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="指标对象" prop="typeObj">
        <el-input
          v-model="queryParams.typeObj"
          placeholder="请输入指标对象"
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
          v-hasPermi="['workflow:tast_norm:add']"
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
          v-hasPermi="['workflow:tast_norm:edit']"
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
          v-hasPermi="['workflow:tast_norm:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['workflow:tast_norm:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="tast_normList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="ID" align="center" prop="id" />
      <el-table-column label="任务标题" align="center" prop="taskTitle" />
      <el-table-column label="指标类型" align="center" prop="type" width="180">
        <template slot-scope="scope">
          <span>{{ typeDict[''+scope.row.type] }}</span>
        </template>
      </el-table-column>
      <el-table-column label="指标对象" align="center" prop="typeObj" />
      <el-table-column label="指标结果" align="center" prop="typeValue" />
      <el-table-column label="备注" align="center" prop="remark" />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['workflow:tast_norm:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['workflow:tast_norm:remove']"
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

    <!-- 添加或修改任务指标结果对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="800px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="120px">

        <el-form-item label="任务ID" prop="workTaskId">
          <el-select v-model="form.workTaskId" placeholder="请选择任务ID" >
            <el-option
                v-for="dict in wk_work_task"
                :key="dict.id"
                :label="dict.title"
                :value="dict.id"
            />
          </el-select>
        </el-form-item>

        <el-form-item label="指标类型" prop="type">
            <el-select v-model="form.type" placeholder="请选择指标类型">
              <el-option
                  v-for="(value, key, index) in typeDict"
                  :key="key"
                  :label="value"
                  :value="key"
              />
            </el-select>
        </el-form-item>


        <el-form-item label="指标对象" prop="typeObj">
          <el-input v-model="form.typeObj" placeholder="请输入指标对象" />
        </el-form-item>

        <el-form-item label="指标结果" prop="typeValue">
          <el-input v-model="form.typeValue" type="textarea" placeholder="请输入内容" />
        </el-form-item>

        <el-form-item label="删除标志" prop="delFlag">
          <el-input v-model="form.delFlag" placeholder="请输入删除标志" />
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
import { listTast_norm, getTast_norm, delTast_norm, addTast_norm, updateTast_norm, getTast_normwk_work_task  } from "@/api/workflow/tast_norm";

export default {
  name: "Tast_norm",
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
      // 任务指标结果表格数据
      tast_normList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
          typeDict: {
        '1': '进出围栏',
        '2': '上传照片和定位',
      },

      wk_work_task: [], // 任务ID
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        workTaskId: null,
        type: null,
        typeObj: null,
        typeValue: null,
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
    this.getwk_work_taskList();
  },
  methods: {
    /** 查询任务指标结果列表 */
    getList() {
      this.loading = true;
      listTast_norm(this.queryParams).then(response => {
        this.tast_normList = response.rows;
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
        workTaskId: null,
        type: null,
        typeObj: null,
        typeValue: null,
        delFlag: null,
        createBy: null,
        createTime: null,
        updateBy: null,
        updateTime: null,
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
      this.title = "添加任务指标结果";
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const id = row.id || this.ids
      getTast_norm(id).then(response => {
        this.form = response.data;
        this.open = true;
        this.title = "修改任务指标结果";
      });
    },
    getwk_work_taskList() {
      getTast_normwk_work_task().then(response => {
        this.wk_work_task = response.data;
      });
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.id != null) {
            updateTast_norm(this.form).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addTast_norm(this.form).then(response => {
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
      this.$modal.confirm('是否确认删除任务指标结果编号为"' + ids + '"的数据项？').then(function() {
        return delTast_norm(ids);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('workflow/tast_norm/export', {
        ...this.queryParams
      }, `tast_norm_${new Date().getTime()}.xlsx`)
    }
  }
};
</script>
