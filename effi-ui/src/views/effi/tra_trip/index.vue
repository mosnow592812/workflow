<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="途强设备码" prop="imei">
        <el-input
          v-model="queryParams.imei"
          placeholder="请输入途强设备码"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="途强设备名称(自设置)" prop="deviceName">
        <el-input
          v-model="queryParams.deviceName"
          placeholder="请输入途强设备名称(自设置)"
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
          v-hasPermi="['effi:tra_trip:add']"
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
          v-hasPermi="['effi:tra_trip:edit']"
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
          v-hasPermi="['effi:tra_trip:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['effi:tra_trip:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="tra_tripList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="${comment}" align="center" prop="id" />
      <el-table-column label="途强ID" align="center" prop="tqId" />
      <el-table-column label="途强设备码" align="center" prop="imei" />
      <el-table-column label="途强设备名称(自设置)" align="center" prop="deviceName" />
      <el-table-column label="行程开始时间" align="center" prop="startTime" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.startTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="行程结束时间" align="center" prop="endTime" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.endTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="开始地址" align="center" prop="startAddr" />
      <el-table-column label="结束地址" align="center" prop="endAddr" />
      <el-table-column label="起始纬度" align="center" prop="startLatitude" />
      <el-table-column label="起始经度" align="center" prop="startLongitude" />
      <el-table-column label="结束纬度" align="center" prop="endLatitude" />
      <el-table-column label="结束经度" align="center" prop="endLongitude" />
      <el-table-column label="最高速度" align="center" prop="highestSpeed" />
      <el-table-column label="平均速度" align="center" prop="averageSpeed" />
      <el-table-column label="总行程(公里)" align="center" prop="mileage" />
      <el-table-column label="总时间(s)" align="center" prop="totalTime" />
      <el-table-column label="待定" align="center" prop="totalLocNum" />
      <el-table-column label="分段类型" align="center" prop="type" />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['effi:tra_trip:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['effi:tra_trip:remove']"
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

    <!-- 添加或修改工牌行程数据对话框 -->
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

        <el-form-item label="行程开始时间" prop="startTime">
          <el-date-picker clearable
            v-model="form.startTime"
            type="date"
            value-format="yyyy-MM-dd"
            placeholder="请选择行程开始时间">
          </el-date-picker>
        </el-form-item>

        <el-form-item label="行程结束时间" prop="endTime">
          <el-date-picker clearable
            v-model="form.endTime"
            type="date"
            value-format="yyyy-MM-dd"
            placeholder="请选择行程结束时间">
          </el-date-picker>
        </el-form-item>

        <el-form-item label="开始地址" prop="startAddr">
          <el-input v-model="form.startAddr" placeholder="请输入开始地址" />
        </el-form-item>

        <el-form-item label="结束地址" prop="endAddr">
          <el-input v-model="form.endAddr" placeholder="请输入结束地址" />
        </el-form-item>

        <el-form-item label="起始纬度" prop="startLatitude">
          <el-input v-model="form.startLatitude" placeholder="请输入起始纬度" />
        </el-form-item>

        <el-form-item label="起始经度" prop="startLongitude">
          <el-input v-model="form.startLongitude" placeholder="请输入起始经度" />
        </el-form-item>

        <el-form-item label="结束纬度" prop="endLatitude">
          <el-input v-model="form.endLatitude" placeholder="请输入结束纬度" />
        </el-form-item>

        <el-form-item label="结束经度" prop="endLongitude">
          <el-input v-model="form.endLongitude" placeholder="请输入结束经度" />
        </el-form-item>

        <el-form-item label="最高速度" prop="highestSpeed">
          <el-input v-model="form.highestSpeed" placeholder="请输入最高速度" />
        </el-form-item>

        <el-form-item label="平均速度" prop="averageSpeed">
          <el-input v-model="form.averageSpeed" placeholder="请输入平均速度" />
        </el-form-item>

        <el-form-item label="总行程(公里)" prop="mileage">
          <el-input v-model="form.mileage" placeholder="请输入总行程(公里)" />
        </el-form-item>

        <el-form-item label="总时间(s)" prop="totalTime">
          <el-input v-model="form.totalTime" placeholder="请输入总时间(s)" />
        </el-form-item>

        <el-form-item label="待定" prop="totalLocNum">
          <el-input v-model="form.totalLocNum" placeholder="请输入待定" />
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
import { listTra_trip, getTra_trip, delTra_trip, addTra_trip, updateTra_trip  } from "@/api/effi/tra_trip";

export default {
  name: "Tra_trip",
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
      // 工牌行程数据表格数据
      tra_tripList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,

      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        imei: null,
        deviceName: null,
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
    /** 查询工牌行程数据列表 */
    getList() {
      this.loading = true;
      listTra_trip(this.queryParams).then(response => {
        this.tra_tripList = response.rows;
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
        startTime: null,
        endTime: null,
        startAddr: null,
        endAddr: null,
        startLatitude: null,
        startLongitude: null,
        endLatitude: null,
        endLongitude: null,
        highestSpeed: null,
        averageSpeed: null,
        mileage: null,
        totalTime: null,
        totalLocNum: null,
        type: null,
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
      this.title = "添加工牌行程数据";
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const id = row.id || this.ids
      getTra_trip(id).then(response => {
        this.form = response.data;
        this.open = true;
        this.title = "修改工牌行程数据";
      });
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.id != null) {
            updateTra_trip(this.form).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addTra_trip(this.form).then(response => {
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
      this.$modal.confirm('是否确认删除工牌行程数据编号为"' + ids + '"的数据项？').then(function() {
        return delTra_trip(ids);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('effi/tra_trip/export', {
        ...this.queryParams
      }, `tra_trip_${new Date().getTime()}.xlsx`)
    }
  }
};
</script>
