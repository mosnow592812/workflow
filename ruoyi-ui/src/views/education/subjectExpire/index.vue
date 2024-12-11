<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="会员" prop="memberId">
        <el-select v-model="queryParams.memberId" placeholder="请选择会员">
          <el-option
              v-for="dict in edu_member"
              :key="dict.id"
              :label="dict.real_name"
              :value="dict.id"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="课程" prop="subjectId">
        <el-select v-model="queryParams.subjectId" placeholder="请选择课程">
          <el-option-group
            v-for="group in edu_subject_mojor"
            :key="group.title"
            :label="group.title">
            <el-option
              v-for="item in group.options"
              :key="item.id"
              :label="item.title"
              :value="item.id">
            </el-option>
          </el-option-group>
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
          v-hasPermi="['education:subjectExpire:add']"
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
          v-hasPermi="['education:subjectExpire:edit']"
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
          v-hasPermi="['education:subjectExpire:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['education:subjectExpire:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="subjectExpireList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="45" align="center" />
      <el-table-column label="id" align="center" prop="id" width="54" />
      <el-table-column label="会员姓名" align="center" prop="realName" />
      <el-table-column label="课程标题" align="center" prop="subjectTitle" />
      <el-table-column label="到期日期" align="center" prop="expireTime" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.expireTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="备注" align="center" prop="remark" />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['education:subjectExpire:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['education:subjectExpire:remove']"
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

    <!-- 添加或修改课程到期时间对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="500px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="80px">
        <el-form-item label="会员" prop="memberId">
          <el-select v-model="form.memberId" placeholder="请选择会员" >
            <el-option
                v-for="dict in edu_member"
                :key="dict.id"
                :label="dict.real_name"
                :value="dict.id"
            />
          </el-select>
        </el-form-item>
        <el-form-item label="课程" prop="subjectId">
          <el-select v-model="form.subjectId" placeholder="请选择课程" >
            <el-option-group
              v-for="group in edu_subject_mojor"
              :key="group.title"
              :label="group.title">
              <el-option
                v-for="item in group.options"
                :key="item.id"
                :label="item.title"
                :value="item.id">
              </el-option>
            </el-option-group>
          </el-select>
        </el-form-item>
        <el-form-item label="到期日期" prop="expireTime">
          <el-date-picker clearable
            v-model="form.expireTime"
            type="date"
            value-format="yyyy-MM-dd"
            placeholder="请选择到期日期">
          </el-date-picker>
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
import { listSubjectExpire, getSubjectExpire, delSubjectExpire, addSubjectExpire, updateSubjectExpire, getSubjectExpireedu_member, getSubjectExpireedu_subject_mojor  } from "@/api/education/subjectExpire";

export default {
  name: "SubjectExpire",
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
      // 课程到期时间表格数据
      subjectExpireList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
              edu_member: [], // 会员
      edu_subject_mojor: [], // 课程
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        memberId: null,
        subjectId: null,
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        memberId: [
          { required: true, message: "会员不能为空", trigger: "blur" }
        ],
        subjectId: [
          { required: true, message: "课程不能为空", trigger: "blur" }
        ],
      }
    };
  },
  created() {
    this.getList();
    this.getedu_memberList();
    this.getedu_subject_mojorList();
  },
  methods: {
    /** 查询课程到期时间列表 */
    getList() {
      this.loading = true;
      listSubjectExpire(this.queryParams).then(response => {
        this.subjectExpireList = response.rows;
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
        memberId: null,
        subjectId: null,
        expireTime: null,
        createBy: null,
        createTime: null,
        updateBy: null,
        updateTime: null,
        delFlag: null,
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
      this.title = "添加课程到期时间";
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const id = row.id || this.ids
      getSubjectExpire(id).then(response => {
        this.form = response.data;
        this.open = true;
        this.title = "修改课程到期时间";
      });
    },
    getedu_memberList() {
      getSubjectExpireedu_member().then(response => {
        this.edu_member = response.data;
      });
    },
    getedu_subject_mojorList() {
      getSubjectExpireedu_subject_mojor().then(response => {
        let allData = response.data;

        let levelArr = allData.filter(item => item.type == 'level');

        levelArr.forEach(item =>{
          item.options = allData.filter(aa => aa.pid == item.id);
        });

        this.edu_subject_mojor = levelArr;
      });
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.id != null) {
            updateSubjectExpire(this.form).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addSubjectExpire(this.form).then(response => {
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
      this.$modal.confirm('是否确认删除课程到期时间编号为"' + ids + '"的数据项？').then(function() {
        return delSubjectExpire(ids);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('education/subjectExpire/export', {
        ...this.queryParams
      }, `subjectExpire_${new Date().getTime()}.xlsx`)
    }
  }
};
</script>
