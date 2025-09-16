<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="设备名称" prop="deviceName">
        <el-input
          v-model="queryParams.deviceName"
          placeholder="请输入设备名称"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="停留地址" prop="address">
        <el-input
          v-model="queryParams.address"
          placeholder="请输入停留地址"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="停留开始时间" prop="startTime">
        <el-date-picker clearable
                        v-model="queryParams.startTime"
                        type="date"
                        value-format="yyyy-MM-dd"
                        placeholder="请选择停留开始时间">
        </el-date-picker>
      </el-form-item>
      <el-form-item label="停留结束时间" prop="endTime">
        <el-date-picker clearable
                        v-model="queryParams.endTime"
                        type="date"
                        value-format="yyyy-MM-dd"
                        placeholder="请选择停留结束时间">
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
          type="danger"
          icon="el-icon-plus"
          size="mini"
          @click="handleAdd"
          v-hasPermi="['effi:traStop:add']"
        >同步</el-button>
      </el-col>
      <!-- <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="el-icon-edit"
          size="mini"
          :disabled="single"
          @click="handleUpdate"
          v-hasPermi="['effi:traStop:edit']"
        >修改</el-button>
      </el-col> -->
      <!-- <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="el-icon-delete"
          size="mini"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['effi:traStop:remove']"
        >删除</el-button>
      </el-col> -->
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['effi:traStop:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="traStopList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="编号" align="center" prop="id" />
<!--      <el-table-column label="途强ID" align="center" prop="tqId" />-->
      <el-table-column label="设备码" align="center" prop="imei" />
      <el-table-column label="设备名称" align="center" prop="deviceName" >
        <template slot-scope="scope">
          <el-tooltip class="item" effect="dark" :content="scope.row.deviceName" placement="right-end">
            <el-tag type="success" size="mini"
                    hit>{{scope.row.deviceName}}</el-tag>
          </el-tooltip>
        </template>
      </el-table-column>
      <el-table-column label="停留时间" align="center" prop="stayTime" />
      <el-table-column label="停留地址" align="center" prop="address" width="280"/>
<!--      <el-table-column label="经度" align="center" prop="latitude" />-->
<!--      <el-table-column label="纬度" align="center" prop="longitude" />-->
      <el-table-column label="停留开始时间" align="center" prop="startTime" width="100" />
      <el-table-column label="停留结束时间" align="center" prop="endTime" width="100" />
<!--      <el-table-column label="停留类型" align="center" prop="stopType" />-->
<!--      <el-table-column label="停留模型" align="center" prop="stopMode" />-->
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['effi:traStop:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['effi:traStop:remove']"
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

    <!-- 添加或修改工牌轨迹停留数据对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="800px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="120px">

        <el-form-item label="途强ID" prop="tqId">
          <el-input v-model="form.tqId" placeholder="请输入途强ID" />
        </el-form-item>

        <el-form-item label="途强设备码" prop="imei">
          <el-input v-model="form.imei" placeholder="请输入途强设备码" />
        </el-form-item>

        <el-form-item label="途强设备名称(自设置)" prop="deviceName">
          <el-input v-model="form.deviceName" placeholder="请输入途强设备名称(自设置)" />
        </el-form-item>

        <el-form-item label="停留时间(s)" prop="stayTime">
          <el-input v-model="form.stayTime" placeholder="请输入停留时间(s)" />
        </el-form-item>

        <el-form-item label="停留地址" prop="address">
          <el-input v-model="form.address" placeholder="请输入停留地址" />
        </el-form-item>

        <el-form-item label="经度" prop="latitude">
          <el-input v-model="form.latitude" placeholder="请输入经度" />
        </el-form-item>

        <el-form-item label="纬度" prop="longitude">
          <el-input v-model="form.longitude" placeholder="请输入纬度" />
        </el-form-item>

        <el-form-item label="停留开始时间" prop="startTime">
          <el-date-picker clearable
                          v-model="form.startTime"
                          type="date"
                          value-format="yyyy-MM-dd"
                          placeholder="请选择停留开始时间">
          </el-date-picker>
        </el-form-item>

        <el-form-item label="停留结束时间" prop="endTime">
          <el-date-picker clearable
                          v-model="form.endTime"
                          type="date"
                          value-format="yyyy-MM-dd"
                          placeholder="请选择停留结束时间">
          </el-date-picker>
        </el-form-item>


        <el-form-item label="停留模型" prop="stopMode">
          <el-input v-model="form.stopMode" placeholder="请输入停留模型" />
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
import { listTra_stop, getTra_stop, delTra_stop, addTra_stop, updateTra_stop  } from "@/api/effi/tra_stop";

export default {
  name: "Tra_stop",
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
      // 工牌轨迹停留数据表格数据
      traStopList: [],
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
        stayTime: null,
        address: null,
        latitude: null,
        longitude: null,
        startTime: null,
        endTime: null,
        stopType: null,
        stopMode: null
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
    /** 查询工牌轨迹停留数据列表 */
    getList() {
      this.loading = true;
      listTra_stop(this.queryParams).then(response => {
        this.traStopList = response.rows;
        response.rows.forEach(r=>{
          r.stayTime = Math.floor(r.stayTime / 3600).toString().padStart(2, '0') +':'+Math.floor((r.stayTime % 3600) / 60).toString().padStart(2, '0') +':'+ (r.stayTime % 60).toString().padStart(2, '0')
        })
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
        stayTime: null,
        address: null,
        latitude: null,
        longitude: null,
        startTime: null,
        endTime: null,
        stopType: null,
        stopMode: null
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
      this.title = "添加工牌轨迹停留数据";
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const id = row.id || this.ids
      getTra_stop(id).then(response => {
        this.form = response.data;
        this.effiTqDevicesList = response.data.effiTqDevicesList;
        this.open = true;
        this.title = "修改工牌轨迹停留数据";
      });
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          this.form.effiTqDevicesList = this.effiTqDevicesList;
          if (this.form.id != null) {
            updateTra_stop(this.form).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addTra_stop(this.form).then(response => {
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
      this.$modal.confirm('是否确认删除工牌轨迹停留数据编号为"' + ids + '"的数据项？').then(function() {
        return delTra_stop(ids);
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
      this.download('effi/tra_stop/export', {
        ...this.queryParams
      }, `traStop_${new Date().getTime()}.xlsx`)
    }
  }
};
</script>
