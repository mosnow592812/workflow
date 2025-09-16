<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="设备码" prop="imei">
        <el-input
          v-model="queryParams.imei"
          placeholder="请输入设备码"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="设备名称" prop="deviceName">
        <el-input
          v-model="queryParams.deviceName"
          placeholder="请输入设备名称"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="定位时间" prop="gpsTime">
        <el-date-picker clearable
                        v-model="queryParams.gpsTime"
                        type="date"
                        value-format="yyyy-MM-dd"
                        placeholder="请选择定位时间">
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
          v-hasPermi="['effi:traData:add']"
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
          v-hasPermi="['effi:traData:edit']"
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
          v-hasPermi="['effi:traData:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['effi:traData:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="traDataList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="编号" align="center" prop="id" />
      <el-table-column label="途强ID" align="center" prop="tqId" />
      <el-table-column label="设备码" align="center" prop="imei" />
      <el-table-column label="设备名称" align="center" prop="deviceName" />
      <el-table-column label="定位时间" align="center" prop="gpsTime" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.gpsTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="网关时间" align="center" prop="gateTime" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.gateTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="平均速度" align="center" prop="speed" />
      <el-table-column label="方向" align="center" prop="direction" />
      <el-table-column label="经度" align="center" prop="longitude" />
      <el-table-column label="纬度" align="center" prop="latitude" />
      <el-table-column label="定位模式" align="center" prop="locType" />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['effi:traData:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['effi:traData:remove']"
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

    <!-- 添加或修改工牌轨迹数据对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="800px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="120px">

        <el-form-item label="途强ID" prop="tqId">
          <el-input v-model="form.tqId" placeholder="请输入途强ID" />
        </el-form-item>

        <el-form-item label="途强设备码" prop="imei">
          <el-input v-model="form.imei" placeholder="请输入途强设备码" />
        </el-form-item>

        <el-form-item label="途强设备名称" prop="deviceName">
          <el-input v-model="form.deviceName" placeholder="请输入途强设备名称" />
        </el-form-item>

        <el-form-item label="定位时间" prop="gpsTime">
          <el-date-picker clearable
                          v-model="form.gpsTime"
                          type="date"
                          value-format="yyyy-MM-dd"
                          placeholder="请选择定位时间">
          </el-date-picker>
        </el-form-item>

        <el-form-item label="网关时间" prop="gateTime">
          <el-date-picker clearable
                          v-model="form.gateTime"
                          type="date"
                          value-format="yyyy-MM-dd"
                          placeholder="请选择网关时间">
          </el-date-picker>
        </el-form-item>

        <el-form-item label="平均速度" prop="speed">
          <el-input v-model="form.speed" placeholder="请输入平均速度" />
        </el-form-item>

        <el-form-item label="方向" prop="direction">
          <el-input v-model="form.direction" placeholder="请输入方向" />
        </el-form-item>

        <el-form-item label="经度" prop="longitude">
          <el-input v-model="form.longitude" placeholder="请输入经度" />
        </el-form-item>

        <el-form-item label="纬度" prop="latitude">
          <el-input v-model="form.latitude" placeholder="请输入纬度" />
        </el-form-item>

        <el-divider content-position="center">用户列（图强）信息</el-divider>
        <el-row :gutter="10" class="mb8">
          <el-col :span="1.5">
            <el-button type="primary" icon="el-icon-plus" size="mini" @click="handleAddEffiTqDevices">添加</el-button>
          </el-col>
          <el-col :span="1.5">
            <el-button type="danger" icon="el-icon-delete" size="mini" @click="handleDeleteEffiTqDevices">删除</el-button>
          </el-col>
        </el-row>
        <el-table :data="effiTqDevicesList" :row-class-name="rowEffiTqDevicesIndex" @selection-change="handleEffiTqDevicesSelectionChange" ref="effiTqDevices">
          <el-table-column type="selection" width="50" align="center" />
          <el-table-column label="序号" align="center" prop="index" width="50"/>
          <el-table-column label="设备名称" prop="deviceName" width="150">
            <template slot-scope="scope">
              <el-input v-model="scope.row.deviceName" placeholder="请输入设备名称" />
            </template>
          </el-table-column>
          <el-table-column label="图强用户ID" prop="userId" width="150">
            <template slot-scope="scope">
              <el-input v-model="scope.row.userId" placeholder="请输入图强用户ID" />
            </template>
          </el-table-column>
          <el-table-column label="导入时间" prop="importTime" width="240">
            <template slot-scope="scope">
              <el-date-picker clearable v-model="scope.row.importTime" type="date" value-format="yyyy-MM-dd" placeholder="请选择导入时间" />
            </template>
          </el-table-column>
          <el-table-column label="到期时间" prop="expirationTime" width="240">
            <template slot-scope="scope">
              <el-date-picker clearable v-model="scope.row.expirationTime" type="date" value-format="yyyy-MM-dd" placeholder="请选择到期时间" />
            </template>
          </el-table-column>
          <el-table-column label="激活时间" prop="activationTime" width="240">
            <template slot-scope="scope">
              <el-date-picker clearable v-model="scope.row.activationTime" type="date" value-format="yyyy-MM-dd" placeholder="请选择激活时间" />
            </template>
          </el-table-column>
        </el-table>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>
  </div>
</template>
<script>
import { listTra_data, getTra_data, delTra_data, addTra_data, updateTra_data  } from "@/api/effi/tra_data";

export default {
  name: "Tra_data",
  data() {
    return {
      // 遮罩层
      loading: true,
      // 选中数组
      ids: [],
      // 子表选中数据
      checkedEffiTqDevices: [],
      // 非单个禁用
      single: true,
      // 非多个禁用
      multiple: true,
      // 显示搜索条件
      showSearch: true,
      // 总条数
      total: 0,
      // 工牌轨迹数据表格数据
      traDataList: [],
      // 用户列（图强）表格数据
      effiTqDevicesList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,

      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        tqId: null,
        imei: null,
        deviceName: null,
        gpsTime: null,
        gateTime: null,
        speed: null,
        direction: null,
        longitude: null,
        latitude: null,
        locType: null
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
    /** 查询工牌轨迹数据列表 */
    getList() {
      this.loading = true;
      listTra_data(this.queryParams).then(response => {
        this.traDataList = response.rows;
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
        tqId: null,
        imei: null,
        deviceName: null,
        createTime: null,
        gpsTime: null,
        gateTime: null,
        speed: null,
        direction: null,
        longitude: null,
        latitude: null,
        locType: null
      };
      this.effiTqDevicesList = [];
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
      this.title = "添加工牌轨迹数据";
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const id = row.id || this.ids
      getTra_data(id).then(response => {
        this.form = response.data;
        this.effiTqDevicesList = response.data.effiTqDevicesList;
        this.open = true;
        this.title = "修改工牌轨迹数据";
      });
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          this.form.effiTqDevicesList = this.effiTqDevicesList;
          if (this.form.id != null) {
            updateTra_data(this.form).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addTra_data(this.form).then(response => {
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
      this.$modal.confirm('是否确认删除工牌轨迹数据编号为"' + ids + '"的数据项？').then(function() {
        return delTra_data(ids);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
    /** 用户列（图强）序号 */
    rowEffiTqDevicesIndex({ row, rowIndex }) {
      row.index = rowIndex + 1;
    },
    /** 用户列（图强）添加按钮操作 */
    handleAddEffiTqDevices() {
      let obj = {};
      obj.deviceName = "";
      obj.userId = "";
      obj.importTime = "";
      obj.expirationTime = "";
      obj.activationTime = "";
      this.effiTqDevicesList.push(obj);
    },
    /** 用户列（图强）删除按钮操作 */
    handleDeleteEffiTqDevices() {
      if (this.checkedEffiTqDevices.length == 0) {
        this.$modal.msgError("请先选择要删除的用户列（图强）数据");
      } else {
        const effiTqDevicesList = this.effiTqDevicesList;
        const checkedEffiTqDevices = this.checkedEffiTqDevices;
        this.effiTqDevicesList = effiTqDevicesList.filter(function(item) {
          return checkedEffiTqDevices.indexOf(item.index) == -1
        });
      }
    },
    /** 复选框选中数据 */
    handleEffiTqDevicesSelectionChange(selection) {
      this.checkedEffiTqDevices = selection.map(item => item.index)
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('effi/tra_data/export', {
        ...this.queryParams
      }, `traData_${new Date().getTime()}.xlsx`)
    }
  }
};
</script>
