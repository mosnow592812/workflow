<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="员工" prop="userName">
        <el-input
          v-model="queryParams.userName"
          placeholder="请输入员工"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="工作" prop="workName">
        <el-input
          v-model="queryParams.workName"
          placeholder="请输入工作"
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
          v-hasPermi="['effi:count_work:add']"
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
          v-hasPermi="['effi:count_work:edit']"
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
          v-hasPermi="['effi:count_work:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['effi:count_work:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="count_workList"
      @selection-change="handleSelectionChange" :span-method="arraySpanMethod">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="ID" align="center" prop="id" />
      <el-table-column label="工作" align="center" prop="workName" />
      <el-table-column label="工作面积(㎡)" align="center" prop="workArea" />
      <el-table-column label="开始时间" align="center" prop="startTime" >
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.startTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="结束时间" align="center" prop="endTime" >
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.endTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="员工" align="center" prop="deviceDTOList">
         <template slot-scope="scope">
           <div v-for="device in scope.row.deviceDTOList">
             <el-tag type="success" size="mini"
                     hit>{{device.deviceName}}</el-tag>
           </div>
        </template>
      </el-table-column>
      <el-table-column label="目标时效(㎡/h)" align="center" prop="targetAging">
        <template slot-scope="scope">
            <div v-for="device in scope.row.deviceDTOList">
              <el-tag type="success" size="mini"
                      hit>{{device.targetEfficiency}}</el-tag>
            </div>
        </template>
      </el-table-column>
      <el-table-column label="实际时效(㎡/h)" align="center" prop="actualAging">
        <template slot-scope="scope">
          <div v-for="device in scope.row.deviceDTOList">
            <el-tag type="success" size="mini"
                    hit>{{device.realEfficiency}}</el-tag>
          </div>
        </template>
      </el-table-column>
      <el-table-column label="负责面积(㎡)" align="center" prop="responsibleArea" >
        <template slot-scope="scope">
            <div v-for="device in scope.row.deviceDTOList">
              <el-tag type="success" size="mini"hit>
                {{device.personalArea}}
              </el-tag>
            </div>
        </template>
      </el-table-column>
      <el-table-column label="停留次数" align="center" prop="stayCount">
        <template slot-scope="scope">
          <div v-for="device in scope.row.deviceDTOList">
            <el-tag :type="device.stopCount > 0 ? 'danger' : 'success'" size="mini"hit>
              {{device.stopCount}}
            </el-tag>
          </div>
        </template>
      </el-table-column>
      <el-table-column label="警告次数" align="center" prop="warningCount" >
        <template slot-scope="scope">
          <div v-for="device in scope.row.deviceDTOList">
            <el-tag :type="device.alarmCount > 0 ? 'danger' : 'success'" size="mini"hit>
               {{device.alarmCount}}
            </el-tag>
          </div>
        </template>
      </el-table-column>
     <!-- <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['effi:count_work:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['effi:count_work:remove']"
          >删除</el-button>
        </template>
      </el-table-column> -->
    </el-table>

    <pagination
      v-show="total>0"
      :total="total"
      :page.sync="queryParams.pageNum"
      :limit.sync="queryParams.pageSize"
      @pagination="getList"
    />

    <!-- 添加或修改工作角度对话框 -->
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

        <el-form-item label="工作" prop="workName">
          <el-input v-model="form.workName" placeholder="请输入工作" />
        </el-form-item>

        <el-form-item label="工作面积" prop="workArea">
          <el-input v-model="form.workArea" placeholder="请输入工作面积" />
        </el-form-item>

        <el-form-item label="目标时效" prop="targetAging">
          <el-input v-model="form.targetAging" placeholder="请输入目标时效" />
        </el-form-item>

        <el-form-item label="实际时效" prop="actualAging">
          <el-input v-model="form.actualAging" placeholder="请输入实际时效" />
        </el-form-item>

        <el-form-item label="负责面积" prop="responsibleArea">
          <el-input v-model="form.responsibleArea" placeholder="请输入负责面积" />
        </el-form-item>

        <el-form-item label="开始时间" prop="startTime">
          <el-date-picker clearable
            v-model="form.startTime"
            type="date"
            value-format="yyyy-MM-dd"
            placeholder="请选择开始时间">
          </el-date-picker>
        </el-form-item>

        <el-form-item label="结束时间" prop="endTime">
          <el-date-picker clearable
            v-model="form.endTime"
            type="date"
            value-format="yyyy-MM-dd"
            placeholder="请选择结束时间">
          </el-date-picker>
        </el-form-item>

        <el-form-item label="停留次数" prop="stayCount">
          <el-input v-model="form.stayCount" placeholder="请输入停留次数" />
        </el-form-item>

        <el-form-item label="警告次数" prop="warningCount">
          <el-input v-model="form.warningCount" placeholder="请输入警告次数" />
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
import { listCount_work,queryCount_work, getCount_work, delCount_work, addCount_work, updateCount_work  } from "@/api/effi/count_work";

export default {
  name: "Count_work",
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
      // 工作角度表格数据
      count_workList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,

      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        userName: null,
        workName: null,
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
    /** 查询工作角度列表 */
    getList() {
      this.loading = true;
      queryCount_work(this.queryParams).then(res=>{
          console.log(res.rows)
          this.count_workList = res.rows;
          this.total = res.rows.length;
          this.loading = false
      })
      // listCount_work(this.queryParams).then(response => {
      //   this.count_workList = response.rows;
      //   this.total = response.total;
      //   this.loading = false;
      // });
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
        workArea: null,
        targetAging: null,
        actualAging: null,
        responsibleArea: null,
        startTime: null,
        endTime: null,
        stayCount: null,
        warningCount: null,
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
      this.title = "添加工作角度";
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const id = row.id || this.ids
      getCount_work(id).then(response => {
        this.form = response.data;
        this.open = true;
        this.title = "修改工作角度";
      });
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.id != null) {
            updateCount_work(this.form).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addCount_work(this.form).then(response => {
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
      this.$modal.confirm('是否确认删除工作角度编号为"' + ids + '"的数据项？').then(function() {
        return delCount_work(ids);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('effi/count_work/export', {
        ...this.queryParams
      }, `count_work_${new Date().getTime()}.xlsx`)
    },
    /** 合并单元格 */
    arraySpanMethod({ row, column, rowIndex, columnIndex }){
      // console.log(rowIndex+'--'+columnIndex)
      // 合并 0 1 2 3 4 5

    }
  }
};
</script>
