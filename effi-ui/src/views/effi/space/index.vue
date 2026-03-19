<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="80px">
      <!-- <el-form-item label="场地名称" prop="title">
        <el-input v-model="queryParams.title" placeholder="请输入场地名称" clearable @keyup.enter.native="handleQuery" />
      </el-form-item> -->
      <el-form-item label="项目名称" prop="deptId">
        <el-select v-model="queryParams.deptId" filterable clearable placeholder="请选择项目">
          <el-option v-for="dept in projectDepts" :key="dept.deptId" :label="dept.deptName" :value="dept.deptId" />
        </el-select>
      </el-form-item>
      <el-form-item label="围栏名称" prop="fenceId">
        <el-select v-model="queryParams.fenceId" filterable placeholder="请选择围栏名称">
          <el-option v-for="dict in effi_tq_fence" :key="dict.id" :label="dict.fence_name" :value="dict.id" />
        </el-select>
      </el-form-item>

      <el-form-item label="土地等级" prop="landGrade">
        <el-select v-model="queryParams.landGrade" clearable placeholder="请选择土地等级">
          <el-option v-for="dict in landGradeOptions" :key="dict.dictValue" :label="dict.dictLabel"
            :value="dict.dictValue" />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button type="primary" plain icon="el-icon-plus" size="mini" @click="handleAdd"
          v-hasPermi="['effi:space:add']">新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="success" plain icon="el-icon-edit" size="mini" :disabled="single" @click="handleUpdate"
          v-hasPermi="['effi:space:edit']">修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="danger" plain icon="el-icon-delete" size="mini" :disabled="multiple" @click="handleDelete"
          v-hasPermi="['effi:space:remove']">删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="warning" plain icon="el-icon-download" size="mini" @click="handleExport"
          v-hasPermi="['effi:space:export']">导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="spaceList" @selection-change="handleSelectionChange">
      <!-- <el-table-column type="selection" width="55" align="center" /> -->
      <!-- <el-table-column label="ID" align="center" prop="id" /> -->
      <el-table-column label="编号" type="index" align="center"/>
      <el-table-column label="项目名称" align="center" prop="deptName" />
      <el-table-column label="围栏名称" align="center" prop="fenceName" />
      <el-table-column label="土地等级" align="center" prop="landGrade">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.effi_land_grade" :value="scope.row.landGrade" />
        </template>
      </el-table-column>
      <el-table-column label="土地面积" align="center" prop="fenceArea">
        <template slot-scope="scope">
          <el-tag  :disable-transitions="true">
            {{scope.row.fenceArea}}平米
          </el-tag>
        </template>
      </el-table-column>
      <el-table-column label="巡查员" align="center" prop="inspector" >
        <template slot-scope="scope">
          <!-- <dict-tag :options="userOptions" :value="scope.row.landGrade" /> -->
          <div v-for="user in userOptions" v-if="scope.row.inspector == user.userId">{{user.nickName}}</div>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" v-if="isAdmin" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button size="mini" type="text" icon="el-icon-edit" @click="handleUpdate(scope.row)"
            v-hasPermi="['effi:space:edit']">修改</el-button>
          <el-button size="mini" type="text" icon="el-icon-delete" @click="handleDelete(scope.row)"
            v-hasPermi="['effi:space:remove']">删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <pagination v-show="total>0" :total="total" :page.sync="queryParams.pageNum" :limit.sync="queryParams.pageSize"
      @pagination="getList" />

    <!-- 添加或修改工作场地对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="800px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="120px">

        <el-form-item label="项目名称" prop="title" v-show="false">
          <el-input v-model="form.title" placeholder="请输入场地名称" />
        </el-form-item>

        <el-form-item label="围栏" prop="fenceId">
          <el-select v-model="form.fenceId" filterable placeholder="请选择围栏ID" @change="handleFenceChange">
            <el-option v-for="dict in effi_tq_fence" :key="dict.id" :label="dict.fence_name" :value="dict.id" />
          </el-select>
        </el-form-item>
        <el-form-item label="项目部门" prop="deptId">
          <el-select v-model="form.deptId" filterable clearable placeholder="请选择项目">
            <el-option v-for="dept in projectDepts" :key="dept.deptId" :label="dept.deptName" :value="dept.deptId" />
          </el-select>
        </el-form-item>

        <el-form-item label="巡查员" prop="inspector">
          <el-select v-model="form.inspector" multiple filterable clearable placeholder="请选择巡查员">
            <el-option v-for="user in userOptions" :key="user.userId" :label="user.nickName"
              :value="user.userId.toString()" />
          </el-select>
        </el-form-item>

        <el-form-item label="土地等级" prop="landGrade">
          <el-select v-model="form.landGrade" clearable placeholder="请选择土地等级">
            <el-option v-for="dict in landGradeOptions" :key="dict.dictValue" :label="dict.dictLabel"
              :value="dict.dictValue" />
          </el-select>
        </el-form-item>
        <el-form-item label="项目说明" prop="remark">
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
  // import { listSpace, getSpace, delSpace, addSpace, updateSpace, getSpaceeffi_tq_fence  } from "@/api/effi/space";
  import {
    listSpace,
    getSpace,
    delSpace,
    addSpace,
    updateSpace,
    getSpaceeffi_tq_fence,
    getUsers,
    getDepts,
    getLandGrades
  } from "@/api/effi/space";

  export default {
    name: "Space",
    dicts: ['effi_land_grade'],
    data() {
      return {
        isAdmin: false,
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
        // 工作场地表格数据
        spaceList: [],
        // 弹出层标题
        title: "",
        // 是否显示弹出层
        open: false,

        effi_tq_fence: [], // 围栏ID
        userOptions: [], // 用户列表（巡查员）
        deptOptions: [], // 部门列表
        landGradeOptions: [], // 土地等级选项
        // 查询参数
        queryParams: {
          pageNum: 1,
          pageSize: 10,
          title: null,
          fenceId: null,
          deptId: null,
          landGrade: null,
        },
        // 表单参数
        form: {},
        // 表单校验
        rules: {
          title: [{
            required: true,
            message: "项目名称不能为空",
            trigger: "blur"
          }, ],
          fenceId: [{
            required: true,
            message: "围栏不能为空",
            trigger: "change"
          }],
        }
      };
    },
    computed: {
      // 过滤出包含"项目"的部门
      projectDepts() {
        return this.deptOptions.filter(dept => dept.deptName && dept.deptName.includes('项目'));
      }
    },
    created() {
      this.getList();
      this.geteffi_tq_fenceList();
      this.loadUsers();
      this.loadDepts();
      this.loadLandGrades();
      if(this.$store.state.user.roles.indexOf('admin') === 0){
        this.isAdmin = true
      }
    },
    methods: {
      /** 查询工作场地列表 */
      getList() {
        this.loading = true;
        listSpace(this.queryParams).then(response => {
          this.spaceList = response.rows;
          this.total = response.total;
          this.loading = false;
        });
      },
      // 加载围栏列表
      geteffi_tq_fenceList() {
        getSpaceeffi_tq_fence().then(response => {
          this.effi_tq_fence = response.data;
        });
      },
      // 加载用户列表
      loadUsers() {
        getUsers().then(response => {
          this.userOptions = response.data || [];
        });
      },
      // 加载部门列表
      loadDepts() {
        getDepts().then(response => {
          this.deptOptions = response.data || [];
        });
      },
      // 加载土地等级
      loadLandGrades() {
        getLandGrades().then(response => {
          this.landGradeOptions = response.data || [];
        });
      },
      // 围栏选择变化时，自动同步项目名称
      handleFenceChange(fenceId) {
        const fence = this.effi_tq_fence.find(f => f.id === fenceId);
        if (fence) {
          this.form.title = fence.fence_name;
        }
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
          fenceId: null,
          inspector: [],
          deptId: null,
          landGrade: null,
          remark: null,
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
        this.single = selection.length !== 1
        this.multiple = !selection.length
      },
      /** 新增按钮操作 */
      handleAdd() {
        this.reset();
        this.open = true;
        this.title = "添加项目";
      },
      /** 修改按钮操作 */
      handleUpdate(row) {
        this.reset();
        const id = row.id || this.ids
        getSpace(id).then(response => {
          this.form = response.data;
          // 处理 inspector 字段（字符串转数组）
          if (this.form.inspector && typeof this.form.inspector === 'string') {
            this.form.inspector = this.form.inspector.split(',');
          } else {
            this.form.inspector = [];
          }
          this.open = true;
          this.title = "修改项目";
        });
      },
      geteffi_tq_fenceList() {
        getSpaceeffi_tq_fence().then(response => {
          this.effi_tq_fence = response.data;
        });
      },
      /** 提交按钮 */
      submitForm() {
        this.$refs["form"].validate(valid => {
          if (valid) {
            // 处理 inspector 字段（数组转字符串）
            const submitData = {
              ...this.form
            };
            if (Array.isArray(submitData.inspector)) {
              submitData.inspector = submitData.inspector.join(',');
            }
            if (this.form.id != null) {
              updateSpace(submitData).then(response => {
                this.$modal.msgSuccess("修改成功");
                this.open = false;
                this.getList();
              });
            } else {
              addSpace(submitData).then(response => {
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
        this.$modal.confirm('是否确认删除项目编号为"' + ids + '"的数据项？').then(function() {
          return delSpace(ids);
        }).then(() => {
          this.getList();
          this.$modal.msgSuccess("删除成功");
        }).catch(() => {});
      },
      /** 导出按钮操作 */
      handleExport() {
        this.download('effi/space/export', {
          ...this.queryParams
        }, `space_${new Date().getTime()}.xlsx`)
      }
    }
  };
</script>
