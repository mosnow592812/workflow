<template>
  <div class="create-wrap">
    <el-form ref="form" :model="form" :rules="rules" label-width="120px">

      <!-- <el-form-item label="任务名称" prop="taskName">
        <el-input v-model="form.taskName" placeholder="请输入任务名称" />
      </el-form-item> -->

      <el-form-item label="工作区域" prop="taskSpaceId">
        <el-select v-model="form.taskSpaceId" filterable placeholder="请选择工作区域">
          <el-option v-for="dict in effi_space" :key="dict.id" :label="dict.fenceName" :value="dict.id" />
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
      <el-form-item label="工作时间" prop="startTime">
        <el-date-picker clearable v-model="form.startTime" type="date" value-format="yyyy-MM-dd"
          placeholder="请选择工作时间">
        </el-date-picker>
      </el-form-item>

      <!-- <el-form-item label="结束时间" prop="endTime">
        <el-date-picker clearable v-model="form.endTime" type="date" value-format="yyyy-MM-dd" placeholder="请选择结束时间">
        </el-date-picker>
      </el-form-item> -->
    </el-form>
    <div slot="footer" class="dialog-footer">
      <el-button type="primary" @click="submitForm">确 定</el-button>
      <el-button @click="cancel">取 消</el-button>
    </div>
  </div>
</template>

<script>
  import { getTask,addTask,updateTask,getTaskeffi_space,getEmployee } from "@/api/effi/task";
  import { listEffi_type } from "@/api/effi/effi_type"
  import user from "../../../store/modules/user";

  export default {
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
        // 任务表格数据
        taskList: [],
        // 弹出层标题
        title: "",
        // 是否显示弹出层
        open: false,
        effi_space: [], // 工作区域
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
    formatDate(date) {
      const y = date.getFullYear()
      const m = String(date.getMonth() + 1).padStart(2, '0')
      const d = String(date.getDate()).padStart(2, '0')
      return `${y}-${m}-${d}`
    },
      // 查询初始表单数据
      async queryBaseData() {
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
        this.ids = selection.map(item => item.taskId)
        this.single = selection.length !== 1
        this.multiple = !selection.length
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
        const taskId = row.taskId || this.ids
        getTask(taskId).then(response => { // 查询工作
          // 处理工种
          this.form = response.data;
          this.open = true;
          this.title = "修改任务";
        });
      },
      geteffi_spaceList() {
        getTaskeffi_space().then(response => {
          console.log(response)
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
              this.form.taskName = this.formatDate(new Date())+'任务 '+Math.ceil(Math.random() * 10000)
              this.form.endTime = this.form.startTime
              console.log(this.form)
              return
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
      }
    }
  };
</script>

<style scoped>
  .create-wrap {
    width: 800px;
    margin-top: 80px;
    margin-left: 80px;
  }
  .dialog-footer {
    margin-left: 50px;
  }
</style>
