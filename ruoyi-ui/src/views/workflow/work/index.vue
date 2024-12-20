<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="工作标题" prop="title">
        <el-input
          v-model="queryParams.title"
          placeholder="请输入工作标题"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="工作类型" prop="type">
        <el-select v-model="queryParams.type" placeholder="请选择工作类型">
          <el-option
              v-for="(value, key, index) in typeDict"
              :key="key"
              :label="value"
              :value="key"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="周期" prop="term">
        <el-select v-model="queryParams.term" placeholder="请选择周期">
          <el-option
              v-for="(value, key, index) in termDict"
              :key="key"
              :label="value"
              :value="key"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="开始时间">
        <el-time-picker clearable
            v-model="queryParams.time"
            range-separator="至"
            value-format="HH:mm:ss"
            start-placeholder="开始时间"
            end-placeholder="结束时间"
            placeholder="请选择开始时间">
        </el-time-picker>
      </el-form-item>
      <el-form-item label="结束时间">
        <el-time-picker clearable
            v-model="queryParams.endTime"
            range-separator="至"
            value-format="HH:mm:ss"
            start-placeholder="开始时间"
            end-placeholder="结束时间"
            placeholder="请选择结束时间">
        </el-time-picker>
      </el-form-item>
      <el-form-item label="有效时间">
        <el-date-picker
          v-model="daterangeTimeRange"
          style="width: 240px"
          value-format="yyyy-MM-dd"
          type="daterange"
          range-separator="-"
          start-placeholder="开始日期"
          end-placeholder="结束日期"
        ></el-date-picker>
      </el-form-item>
      <el-form-item label="用户列表" prop="userIds">
        <el-select v-model="queryParams.userIds" placeholder="请选择用户列表">
          <el-option
              v-for="dict in sys_user"
              :key="dict.user_id"
              :label="dict.nick_name"
              :value="dict.user_id"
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
          v-hasPermi="['workflow:work:add']"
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
          v-hasPermi="['workflow:work:edit']"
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
          v-hasPermi="['workflow:work:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['workflow:work:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="workList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="ID" align="center" prop="id" />
      <el-table-column label="工作标题" align="center" prop="title" />
      <el-table-column label="工作内容详细" align="center" prop="descContent" />
      <el-table-column label="工作类型" align="center" prop="type" width="180">
        <template slot-scope="scope">
          <span>{{ typeDict[''+scope.row.type] }}</span>
        </template>
      </el-table-column>
      <el-table-column label="周期" align="center" prop="term" width="180">
        <template slot-scope="scope">
          <span>{{ termDict[''+scope.row.term] }}</span>
        </template>
      </el-table-column>
      <el-table-column label="开始时间" align="center" prop="time" />
      <el-table-column label="结束时间" align="center" prop="endTime" />
      <el-table-column label="有效时间" align="center" prop="timeRange" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.timeRange, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="用户昵称" align="center" prop="nickName" />
      <el-table-column label="备注" align="center" prop="remark" />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['workflow:work:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['workflow:work:remove']"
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

    <!-- 添加或修改工作内容对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="800px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="120px">

        <el-form-item label="工作标题" prop="title">
          <el-input v-model="form.title" placeholder="请输入工作标题" />
        </el-form-item>

        <el-form-item label="工作内容详细">
          <editor v-model="form.descContent" :min-height="192"/>
        </el-form-item>

        <el-form-item label="工作类型" prop="type">
            <el-select v-model="form.type" placeholder="请选择工作类型">
              <el-option
                  v-for="(value, key, index) in typeDict"
                  :key="key"
                  :label="value"
                  :value="key"
              />
            </el-select>
        </el-form-item>


        <el-form-item label="周期" prop="term">
            <el-select v-model="form.term" placeholder="请选择周期">
              <el-option
                  v-for="(value, key, index) in termDict"
                  :key="key"
                  :label="value"
                  :value="key"
              />
            </el-select>
        </el-form-item>


        <el-form-item label="开始时间" prop="time">
          <el-time-picker clearable
            v-model="form.time"
            range-separator="至"
            value-format="HH:mm:ss"
            start-placeholder="开始时间"
            end-placeholder="结束时间"
            placeholder="请选择开始时间">
          </el-time-picker>
        </el-form-item>

        <el-form-item label="结束时间" prop="endTime">
          <el-time-picker clearable
            v-model="form.endTime"
            range-separator="至"
            value-format="HH:mm:ss"
            start-placeholder="开始时间"
            end-placeholder="结束时间"
            placeholder="请选择结束时间">
          </el-time-picker>
        </el-form-item>

        <el-form-item label="有效时间" prop="timeRange">
          <el-date-picker clearable
            v-model="form.timeRange"
            type="date"
            value-format="yyyy-MM-dd"
            placeholder="请选择有效时间">
          </el-date-picker>
        </el-form-item>

        <el-form-item label="用户列表" prop="userIds">
          <el-select v-model="form.userIds" placeholder="请选择用户列表" multiple>
            <el-option
                v-for="dict in sys_user"
                :key="dict.user_id"
                :label="dict.nick_name"
                :value="dict.user_id"
            />
          </el-select>
        </el-form-item>

        <el-form-item label="备注" prop="remark">
          <el-input v-model="form.remark" type="textarea" placeholder="请输入内容" />
        </el-form-item>
        <el-divider content-position="center">工作指标信息</el-divider>
        <el-row :gutter="10" class="mb8">
          <el-col :span="1.5">
            <el-button type="primary" icon="el-icon-plus" size="mini" @click="handleAddWkWorkNorm">添加</el-button>
          </el-col>
          <el-col :span="1.5">
            <el-button type="danger" icon="el-icon-delete" size="mini" @click="handleDeleteWkWorkNorm">删除</el-button>
          </el-col>
        </el-row>
        <el-table :data="wkWorkNormList" :row-class-name="rowWkWorkNormIndex" @selection-change="handleWkWorkNormSelectionChange" ref="wkWorkNorm">
          <el-table-column type="selection" width="50" align="center" />
          <el-table-column label="序号" align="center" prop="index" width="50"/>
          <el-table-column label="指标类型" align="center" prop="type" width="180">
            <template slot-scope="scope">
              <el-select v-model="scope.row.type" placeholder="请选择指标类型">
                <el-option
                    v-for="(value, key, index) in typeSubDict"
                    :key="key"
                    :label="value"
                    :value="key"
                />
              </el-select>
            </template>
          </el-table-column>
          <el-table-column label="指标对象" prop="typeObj" width="150">
            <template slot-scope="scope">
              <el-input v-model="scope.row.typeObj" placeholder="请输入指标对象" />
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
import { listWork, getWork, delWork, addWork, updateWork, getWorksys_user  } from "@/api/workflow/work";

export default {
  name: "Work",
  data() {
    return {
      // 遮罩层
      loading: true,
      // 选中数组
      ids: [],
      // 子表选中数据
      checkedWkWorkNorm: [],
      // 非单个禁用
      single: true,
      // 非多个禁用
      multiple: true,
      // 显示搜索条件
      showSearch: true,
      // 总条数
      total: 0,
      // 工作内容表格数据
      workList: [],
      // 工作指标表格数据
      wkWorkNormList: [],
      typeSubDict: {
          '1': '进出围栏',
          '2': '上传照片和定位',
      },
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      typeDict: {
        '1': '大件网格件',
        '2': '分拣桶站',
        '3': '绿化',
        '4': '保洁',
        '5': '垃圾分类',
      },
      termDict: {
        '1': '一次性',
        '2': '工作日',
        '3': '自定义',
      },
      // 备注时间范围
      daterangeTimeRange: [],
    
      sys_user: [], // 用户列表
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        title: null,
        descContent: null,
        type: null,
        term: null,
        time: null,
        endTime: null,
        timeRange: null,
        userIds: null,
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        title: [
          { required: true, message: "工作标题不能为空", trigger: "blur" }
        ],
        type: [
          { required: true, message: "工作类型不能为空", trigger: "change" }
        ],
        term: [
          { required: true, message: "周期不能为空", trigger: "blur" }
        ],
        time: [
          { required: true, message: "开始时间不能为空", trigger: "blur" }
        ],
        endTime: [
          { required: true, message: "结束时间不能为空", trigger: "blur" }
        ],
        timeRange: [
          { required: true, message: "有效时间不能为空", trigger: "blur" }
        ],
      }
    };
  },
  created() {
    this.getList();
    this.getsys_userList();
  },
  methods: {
    /** 查询工作内容列表 */
    getList() {
      this.loading = true;
      this.queryParams.params = {};
      if (null != this.daterangeTimeRange && '' != this.daterangeTimeRange) {
        this.queryParams.params["beginTimeRange"] = this.daterangeTimeRange[0];
        this.queryParams.params["endTimeRange"] = this.daterangeTimeRange[1];
      }
      listWork(this.queryParams).then(response => {
        this.workList = response.rows;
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
        title: null,
        descContent: null,
        type: null,
        term: null,
        time: null,
        endTime: null,
        timeRange: null,
        userIds: null,
        remark: null,
        delFlag: null,
        createBy: null,
        createTime: null,
        updateBy: null,
        updateTime: null
      };
      this.wkWorkNormList = [];
      this.resetForm("form");
    },
    /** 搜索按钮操作 */
    handleQuery() {
      this.queryParams.pageNum = 1;
      this.getList();
    },
    /** 重置按钮操作 */
    resetQuery() {
      this.daterangeTimeRange = [];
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
      this.title = "添加工作内容";
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const id = row.id || this.ids
      getWork(id).then(response => {
        this.form = response.data;
        this.form.userIds = this.form.userIds?.split(",").map(function(inum){
          return+inum;
        });
        this.wkWorkNormList = response.data.wkWorkNormList;
        this.open = true;
        this.title = "修改工作内容";
      });
    },
    getsys_userList() {
      getWorksys_user().then(response => {
        this.sys_user = response.data;
      });
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          this.form.userIds = this.form.userIds?.join(",");
          this.form.wkWorkNormList = this.wkWorkNormList;
          if (this.form.id != null) {
            updateWork(this.form).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addWork(this.form).then(response => {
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
      this.$modal.confirm('是否确认删除工作内容编号为"' + ids + '"的数据项？').then(function() {
        return delWork(ids);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
	/** 工作指标序号 */
    rowWkWorkNormIndex({ row, rowIndex }) {
      row.index = rowIndex + 1;
    },
    /** 工作指标添加按钮操作 */
    handleAddWkWorkNorm() {
      let obj = {};
      obj.type = "";
      obj.typeObj = "";
      obj.remark = "";
      this.wkWorkNormList.push(obj);
    },
    /** 工作指标删除按钮操作 */
    handleDeleteWkWorkNorm() {
      if (this.checkedWkWorkNorm.length == 0) {
        this.$modal.msgError("请先选择要删除的工作指标数据");
      } else {
        const wkWorkNormList = this.wkWorkNormList;
        const checkedWkWorkNorm = this.checkedWkWorkNorm;
        this.wkWorkNormList = wkWorkNormList.filter(function(item) {
          return checkedWkWorkNorm.indexOf(item.index) == -1
        });
      }
    },
    /** 复选框选中数据 */
    handleWkWorkNormSelectionChange(selection) {
      this.checkedWkWorkNorm = selection.map(item => item.index)
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('workflow/work/export', {
        ...this.queryParams
      }, `work_${new Date().getTime()}.xlsx`)
    }
  }
};
</script>
