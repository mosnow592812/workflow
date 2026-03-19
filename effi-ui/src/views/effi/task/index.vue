<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
     <!-- <el-form-item label="任务名称" prop="taskName">
        <el-input v-model="queryParams.taskName" placeholder="请输入任务名称" clearable @keyup.enter.native="handleQuery" />
      </el-form-item> -->
      <el-form-item label="工作区域" prop="taskSpaceId">
        <el-select v-model="queryParams.taskSpaceId" filterable placeholder="请选择工作区域">
          <el-option v-for="dict in effi_space" :key="dict.id" :label="dict.title" :value="dict.id" />
        </el-select>
      </el-form-item>
      <el-form-item label="开始时间" prop="startTime">
        <el-date-picker clearable v-model="queryParams.startTime" type="date" value-format="yyyy-MM-dd"
          placeholder="请选择开始时间">
        </el-date-picker>
      </el-form-item>
      <el-form-item label="结束时间" prop="endTime">
        <el-date-picker clearable v-model="queryParams.endTime" type="date" value-format="yyyy-MM-dd"
          placeholder="请选择结束时间">
        </el-date-picker>
      </el-form-item>
     <!-- <el-form-item label="任务状态" prop="status">
        <el-select v-model="queryParams.status" placeholder="请选择任务状态" clearable>
          <el-option v-for="dict in dict.type.task_status" :key="dict.value" :label="dict.label" :value="dict.value" />
        </el-select>
      </el-form-item> -->
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <!-- <el-col :span="1.5">
        <el-button type="primary" plain icon="el-icon-plus" size="mini" @click="handleAdd"
          v-hasPermi="['effi:task:add']">新增</el-button>
      </el-col> -->
      <el-col :span="1.5">
        <el-button type="success" plain icon="el-icon-edit" size="mini" :disabled="single" @click="handleUpdate"
          v-hasPermi="['effi:task:edit']">修改</el-button>
      </el-col>
     <!-- <el-col :span="1.5">
        <el-button type="danger" plain icon="el-icon-delete" size="mini" :disabled="multiple" @click="handleDelete"
          v-hasPermi="['effi:task:remove']">删除</el-button>
      </el-col> -->
      <!-- <el-col :span="1.5">
        <el-button type="warning" plain icon="el-icon-download" size="mini" @click="handleExport"
          v-hasPermi="['effi:task:export']">导出</el-button>
      </el-col> -->
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="taskList" highlight-current-row @current-change="handleCurrentChange">
      <el-table-column width="55" align="center">
        <template slot-scope="scope">
          <el-radio
            v-model="selectedTaskId"
            :label="scope.row.taskId"
            :disabled="scope.row.status === 1"
          >&nbsp;</el-radio>
        </template>
      </el-table-column>
      <el-table-column label="工作时间" align="center" prop="startTime" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.startTime, '{y}/{m}/{d}') }}</span>
        </template>
      </el-table-column>
      <!-- <el-table-column label="ID" align="center" prop="taskId" /> -->
      <!-- <el-table-column label="任务名称" align="center" prop="taskName" /> -->
      <el-table-column label="工作区域" align="center" prop="title" />
      <!-- <el-table-column label="工作列表" align="center" prop="workList">
        <template slot-scope="scope">
          <div v-for="(work,idx) in scope.row.workMapDTOList" >
            {{work.title}}
          </div>
        </template>
      </el-table-column> -->
      <el-table-column label="员工列表" align="center" prop="workList">
        <template slot-scope="scope">
          <div v-for="(work,idx) in scope.row.workMapDTOList" :dd-index="idx">
            <div v-for="(user,uidx) in work.taskWorkUserDTOList">{{work.jobName}}--{{user.nickName}}--
              <el-tag size="mini"
                  :type="user.jobStatus === 0 ? 'info' : (user.jobStatus === 1 ? 'success'
                    : (user.jobStatus === 2 ? 'warning' : 'danger'))"
                  effect="dark">
                  {{ user.jobStatus === 0 ? '未开始' : (user.jobStatus === 1 ? '已完成' : (user.jobStatus === 2 ? '待返工' : '待巡检')) }}
                </el-tag>
            </div>
            <el-divider v-if="idx != scope.row.workMapDTOList.length - 1"></el-divider>
          </div>
        </template>
      </el-table-column>

      <!-- <el-table-column label="结束时间" align="center" prop="endTime" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.endTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column> -->
      <el-table-column label="任务状态" align="center" prop="status">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.task_status" :value="scope.row.status" />
        </template>
      </el-table-column>
      <el-table-column label="工作照片" align="center">
        <template slot-scope="scope">
         <div v-for="(work,idx) in scope.row.workMapDTOList" :dd-index="idx">
            <div v-for="(user,uidx) in work.taskWorkUserDTOList"><Album :imageList="user.imageList"></Album></div>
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
            v-hasPermi="['effi:task:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['effi:task:remove']"
          >删除</el-button>
        </template>
      </el-table-column> -->
    </el-table>

    <pagination v-show="total>0" :total="total" :page.sync="queryParams.pageNum" :limit.sync="queryParams.pageSize"
      @pagination="getList" />

    <!-- 添加或修改任务对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="800px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="120px">

        <el-form-item label="任务名称" prop="taskName">
          <el-input v-model="form.taskName" placeholder="请输入任务名称" />
        </el-form-item>

        <el-form-item label="工作区域" prop="taskSpaceId">
          <el-select v-model="form.taskSpaceId" filterable placeholder="请选择工作区域">
            <el-option v-for="dict in effi_space" :key="dict.id" :label="dict.title" :value="dict.id" />
          </el-select>
        </el-form-item>
        <!-- 选择工作 -->
        <el-form-item label="选择工种" prop="types">
          <!-- <el-checkbox-group v-model="form.types" size="small">
               <el-checkbox-button v-for="effiType in effiTypes" @change="checkType(effiType)" :label="effiType.title" :key="effiType.id">{{effiType.title}}</el-checkbox-button>
          </el-checkbox-group> -->
          <el-checkbox-group v-model="selectedWorkTypes" @change="handleWorkTypeChange">
            <el-checkbox v-for="(item, index) in workTypeList" :key="index" :label="item" size="mini">
              {{ item }}
            </el-checkbox>
          </el-checkbox-group>
        </el-form-item>


        <!-- 选择工人 -->
        <el-form-item label="选择员工" prop="types">
          <div class="checkbox-row" v-for="(workType, idx) in selectedWorkTypes" :key="idx">
            <el-tag type="danger">{{ workType }}</el-tag>
            <el-checkbox-group v-model="checkedOptionMap[workType]" size="mini" @change="handleEmplyeeChange">
              <el-checkbox v-for="(opt, optIdx) in workOptionMap[workType]" :key="optIdx" :label="opt">
                {{ opt.nickName }}
              </el-checkbox>
            </el-checkbox-group>
          </div>
        </el-form-item>
        <el-form-item label="开始时间" prop="startTime">
          <el-date-picker clearable v-model="form.startTime" type="date" value-format="yyyy-MM-dd"
            placeholder="请选择开始时间">
          </el-date-picker>
        </el-form-item>

        <el-form-item label="结束时间" prop="endTime">
          <el-date-picker clearable v-model="form.endTime" type="date" value-format="yyyy-MM-dd" placeholder="请选择结束时间">
          </el-date-picker>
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
  import {
    listTask,
    getTask,
    delTask,
    addTask,
    updateTask,
    getTaskeffi_space,
    getEmployee
  } from "@/api/effi/task";
  import {
    listEffi_type
  } from "@/api/effi/effi_type"
  import user from "../../../store/modules/user";
  export default {
    dicts: ['task_status'],
    data() {
      return {
        // 所有工种列表（可从接口获取）
        workTypeList: [],
        // 已选中的工种（多选）
        selectedWorkTypes: [],
        // 工种对应的选项（可从接口获取）
        workOptionMap: {},
        // 存储每个工种已勾选的选项（键：工种名，值：勾选的选项数组）
        checkedOptionMap: {},
        finalData: [], // 最终组装的数据结构
        // 遮罩层
        loading: true,
        // 单选选中的任务ID
        selectedTaskId: null,
        // 单选选中的行数据
        selectedRow: null,
        // 非单个禁用（已完成任务不可修改）
        single: true,
        // 非多个禁用
        multiple: true,
        // 显示搜索条件
        showSearch: true,
        // 总条数
        total: 0,
        // 任务表格数据
        taskList: [],
        // 弹出层标题
        title: "",
        // 是否显示弹出层
        open: false,
        effi_space: [], // 工作区域
        // 查询参数
        queryParams: {
          pageNum: 1,
          pageSize: 10,
          taskName: null,
          taskSpaceId: null,
          startTime: null,
          endTime: null,
          status: null,
        },
        effiTypes: [], // 工种
        listUser: [], // 员工
        // 表单参数
        form: {},
        // 表单校验
        rules: {
          taskName: [{
            required: true,
            message: "任务名称不能为空",
            trigger: "blur"
          }],
          taskSpaceId: [{
            required: true,
            message: "工作区域不能为空",
            trigger: "change"
          }],
          startTime: [{
            required: true,
            message: "开始时间不能为空",
            trigger: "blur"
          }],
          endTime: [{
            required: true,
            message: "结束时间不能为空",
            trigger: "blur"
          }]
        }
      };
    },
    created() {
      this.getList();
      this.geteffi_spaceList();
      this.queryBaseData();
    },
    methods: {
      // 监听工种选择变化，初始化对应选项的勾选状态
      handleWorkTypeChange() {
        this.selectedWorkTypes.forEach(workType => {
          if (!this.checkedOptionMap[workType]) {
            this.$set(this.checkedOptionMap, workType, []);
          }
        });
        this.handleEmplyeeChange();
      },
      // 监听员工选择变化
      handleEmplyeeChange() {
        this.finalData = this.selectedWorkTypes.map(workType => {
          // 这里的user对应工种下勾选的工作项（可替换为实际员工选择）
          return {
            jobName: workType,
            userList: this.checkedOptionMap[workType] || []
          };
        });
        console.log('最终数据结构：', this.finalData);
        // 可在这里将finalData提交给后端
        this.form.workMap = this.finalData
      },
      /** 查询任务列表 */
      getList() {
        this.loading = true;
        listTask(this.queryParams).then(response => {
          let data = response.rows
          data.forEach(d=>{
            d.workMapDTOList.forEach(w=>{
              w.taskWorkUserDTOList.forEach(u=>{
                let imageList = []
                u.taskUserUploadList.forEach(p=>{
                  const photoPath = p.photoPath
                  imageList.push({src:process.env.VUE_APP_BASE_API+photoPath})
                })
                u.imageList = imageList
              })
            })
          })
          console.log(data)
          this.taskList = response.rows;
          this.total = response.total;
          this.loading = false;
          // 重置单选状态
          this.selectedTaskId = null;
          this.selectedRow = null;
          this.single = true;
        });
      },
      // 查询初始表单数据
      queryBaseData() {
        return new Promise(async (resolve) => {
          try {
            const typeArr = await listEffi_type();
            if (typeArr.code === 200) {
              const userArr = await getEmployee();
              let userList = []
              let mapObj = {}
              if (userArr.code === 200) {
                if (userArr.data.length > 0) {
                  userArr.data.forEach(u => {
                    userList.push({
                      nickName: u.nickName,
                      userId: u.userId
                    })
                  })
                  this.listUser = userList
                }
              }
              if (typeArr.rows.length > 0) {
                this.workTypeList = []
                typeArr.rows.forEach(t => {
                  this.effiTypes.push({
                    'jobName': t.title,
                    'id': t.id
                  })
                  this.workTypeList.push(t.title)
                  mapObj[t.title] = userList
                })
              }
              this.workOptionMap = mapObj
            }
          } catch (err) {
            console.log(err)
            console.log('数据查询异常')
          }
          resolve()
        })
      },
      // 取消按钮
      cancel() {
        this.open = false;
        this.reset();
      },
      // 表单重置
      reset() {
        this.form = {
          taskId: null,
          taskName: null,
          taskSpaceId: null,
          workMap: [],
          startTime: null,
          endTime: null
        };
        this.selectedWorkTypes = [];
        this.checkedOptionMap = {};
        this.finalData = [];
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
      // 单选行变化
      handleCurrentChange(row) {
        this.selectedRow = row
        this.selectedTaskId = row ? row.taskId : null
        // 未选中或已完成任务不可修改
        this.single = !row || row.status === 1
        this.multiple = !row
      },
      /** 新增按钮操作 */
      handleAdd() {
        this.reset();
        this.open = true;
        this.title = "添加任务";

      },
      /** 修改按钮操作 */
      handleUpdate(row) {
        this.reset();
        const taskId = (row && row.taskId) || this.selectedTaskId
        // 确保基础数据（工种/员工列表）已加载完成再回填
        const doFill = () => {
          getTask(taskId).then(response => {
            this.form = response.data;

            // 回填工种和员工勾选状态
            const workMapDTOList = response.data.workMapDTOList || []

            // 1. 回填已选工种
            this.selectedWorkTypes = workMapDTOList
              .filter(w => w.jobName)
              .map(w => w.jobName)

            // 2. 回填每个工种已勾选的员工
            const newCheckedMap = {}
            workMapDTOList.forEach(w => {
              if (!w.jobName) return
              const assignedIds = (w.taskWorkUserDTOList || []).map(u => u.userId)
              const allOpts = this.workOptionMap[w.jobName] || []
              newCheckedMap[w.jobName] = allOpts.filter(opt => assignedIds.includes(opt.userId))
            })
            this.checkedOptionMap = newCheckedMap

            // 同步 finalData
            this.finalData = this.selectedWorkTypes.map(jobName => ({
              jobName,
              userList: newCheckedMap[jobName] || []
            }))
            this.form.workMap = this.finalData

            this.open = true;
            this.title = "修改任务";
          });
        }

        if (this.workTypeList.length > 0) {
          doFill()
        } else {
          // 基础数据还未加载，等待加载完再执行
          this.queryBaseData().then(() => doFill())
        }
      },
      geteffi_spaceList() {
        getTaskeffi_space().then(response => {
          this.effi_space = response.rows;
        });
      },
      /** 提交按钮 */
      submitForm() {
        this.$refs["form"].validate(valid => {
          if (valid) {
            if (this.form.taskId != null) {
              console.log(this.form)
              updateTask(this.form).then(response => {
                this.$modal.msgSuccess("修改成功");
                this.open = false;
                this.getList();
              });
            } else {
              addTask(this.form).then(response => {
                this.$modal.msgSuccess("新增成功");
                this.open = false;
                this.getList();
                this.resetFormData();
              });
            }
          }
        });
      },
      resetFormData(){
        this.form = {}
        this.queryBaseData();
      },
      /** 删除按钮操作 */
      handleDelete(row) {
        const taskIds = row.taskId || this.selectedTaskId;
        this.$modal.confirm('是否确认删除任务编号为"' + taskIds + '"的数据项？').then(function() {
          return delTask(taskIds);
        }).then(() => {
          this.getList();
          this.$modal.msgSuccess("删除成功");
        }).catch(() => {});
      },
      /** 导出按钮操作 */
      handleExport() {
        this.download('task/task/export', {
          ...this.queryParams
        }, `task_${new Date().getTime()}.xlsx`)
      }
    }
  };
</script>
<style scoped>
  /* .work-type-container {
    padding: 10px 0;
  }
  .work-type-header {
    margin-bottom: 15px;
    line-height: 32px;
  }
  .required {
    color: #f56c6c;
  }
  .el-checkbox {
    margin-left: 8px;
  }
  .checkbox-row {
    margin: 10px 0;
    line-height: 32px;
  } */
  .el-divider--horizontal {
    margin: 10px 0 !important;
  }
</style>
