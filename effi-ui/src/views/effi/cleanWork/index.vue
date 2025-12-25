<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="工作日期" prop="cleanDate">
        <el-date-picker clearable
          v-model="queryParams.cleanDate"
          type="date"
          value-format="yyyy-MM-dd"
          placeholder="请选择工作日期">
        </el-date-picker>
      </el-form-item>
      <el-form-item label="绑定设备" prop="deviceId">
        <el-select v-model="queryParams.deviceId" placeholder="请选择员工绑定设备">
          <el-option
              v-for="dict in effi_tq_devices"
              :key="dict.imei"
              :label="dict.device_name"
              :value="dict.imei"
          />
        </el-select>
      </el-form-item>
      <el-form-item>

        <el-row :gutter="10" class="mb8">
          <el-col :span="1.5">
            <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
            <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
          </el-col>
          <el-col :span="1.5">
            <el-button
              type="warning"
              plain
              icon="el-icon-download"
              size="mini"
              @click="handleExport"
              v-hasPermi="['effi:cleanWork:export']"
            >导出</el-button>
          </el-col>
          <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
        </el-row>
      </el-form-item>
    </el-form>



    <el-table v-loading="loading" :data="cleanWorkList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="ID" align="center" prop="id" />
      <el-table-column label="工作日期" align="center" prop="cleanDate" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.cleanDate, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="IMEI" align="center" prop="imei" />
      <el-table-column label="设备名称" align="center" prop="deviceName" />
      <el-table-column label="负责街道数量" align="center" prop="bindStreetCount" />
      <el-table-column label="扫街数量" align="center" prop="cleanStreetCount" />
      <el-table-column label="最早分拣时间" align="center" prop="firstSortingTime" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.firstSortingTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="最晚分拣时间" align="center" prop="lastSortingTime" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.lastSortingTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="停留次数" align="center" prop="stopAlarmCount" />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['effi:cleanWork:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['effi:cleanWork:remove']"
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

    <!-- 添加或修改保洁工作数据对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="800px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="120px">
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>
  </div>
</template>
        <script>
import { listCleanWork, getCleanWork, delCleanWork, addCleanWork, updateCleanWork, getCleanWorkeffi_tq_devices  } from "@/api/effi/cleanWork";

export default {
  name: "CleanWork",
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
      // 保洁工作数据表格数据
      cleanWorkList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,

      effi_tq_devices: [], // 员工绑定设备ID
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        cleanDate: null,
        deviceId: null,
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        cleanDate: [
          { required: true, message: "工作日期不能为空", trigger: "blur" }
        ],
        deviceId: [
          { required: true, message: "员工绑定设备ID不能为空", trigger: "change" }
        ],
        bindStreetCount: [
          { required: true, message: "负责街道数量不能为空", trigger: "blur" }
        ],
        cleanStreetCount: [
          { required: true, message: "实际扫了多少街道不能为空", trigger: "blur" }
        ],
        firstSortingTime: [
          { required: true, message: "最早分拣时间不能为空", trigger: "blur" }
        ],
        lastSortingTime: [
          { required: true, message: "最晚分拣时间不能为空", trigger: "blur" }
        ],
        stopAlarmCount: [
          { required: true, message: "停留警告次数不能为空", trigger: "blur" }
        ]
      }
    };
  },
  created() {
    this.getList();
    this.geteffi_tq_devicesList();
  },
  methods: {
    /** 查询保洁工作数据列表 */
    getList() {
      this.loading = true;
      listCleanWork(this.queryParams).then(response => {
        this.cleanWorkList = response.rows;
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
        cleanDate: null,
        deviceId: null,
        bindStreetCount: null,
        cleanStreetCount: null,
        firstSortingTime: null,
        lastSortingTime: null,
        stopAlarmCount: null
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
      this.title = "添加保洁工作数据";
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const id = row.id || this.ids
      getCleanWork(id).then(response => {
        this.form = response.data;
        this.form.deviceId = this.form.deviceId?.split(",").map(function(inum){
          return+inum;
        });
        this.open = true;
        this.title = "修改保洁工作数据";
      });
    },
    geteffi_tq_devicesList() {
      getCleanWorkeffi_tq_devices().then(response => {
        this.effi_tq_devices = response.data;
      });
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          this.form.deviceId = this.form.deviceId?.join(",");
          if (this.form.id != null) {
            updateCleanWork(this.form).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addCleanWork(this.form).then(response => {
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
      this.$modal.confirm('是否确认删除保洁工作数据编号为"' + ids + '"的数据项？').then(function() {
        return delCleanWork(ids);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('effi/cleanWork/export', {
        ...this.queryParams
      }, `cleanWork_${new Date().getTime()}.xlsx`)
    }
  }
};
</script>
