<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="80px">
      <el-form-item label="配置名称" prop="configName">
        <el-input v-model="queryParams.configName" placeholder="请输入配置名称" clearable @keyup.enter.native="handleQuery" />
      </el-form-item>
      <el-form-item label="状态" prop="status">
        <el-select v-model="queryParams.status" clearable placeholder="请选择状态">
          <el-option label="正常" value="0" />
          <el-option label="停用" value="1" />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button type="primary" plain icon="el-icon-plus" size="mini" @click="handleAdd" v-hasPermi="['effi:restConfig:add']">新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="success" plain icon="el-icon-edit" size="mini" :disabled="single" @click="handleUpdate" v-hasPermi="['effi:restConfig:edit']">修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="danger" plain icon="el-icon-delete" size="mini" :disabled="multiple" @click="handleDelete" v-hasPermi="['effi:restConfig:remove']">删除</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="configList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="ID" prop="id" width="60" align="center" />
      <el-table-column label="配置名称" prop="configName" align="center" min-width="50" />
      <el-table-column label="上班时间" align="center" width="110">
        <template slot-scope="scope">
          <span>{{ scope.row.workStart }} ~ {{ scope.row.workEnd }}</span>
        </template>
      </el-table-column>
      <el-table-column label="午休时间" align="center" width="110">
        <template slot-scope="scope">
          <el-tag type="warning" size="small">{{ scope.row.restStart }} ~ {{ scope.row.restEnd }}</el-tag>
        </template>
      </el-table-column>
      <!-- <el-table-column label="是否默认" align="center" width="90">
        <template slot-scope="scope">
          <el-tag :type="scope.row.isDefault === '1' ? 'success' : 'info'" size="small">
            {{ scope.row.isDefault === '1' ? '默认' : '—' }}
          </el-tag>
        </template>
      </el-table-column> -->
      <!-- <el-table-column label="状态" align="center" width="80">
        <template slot-scope="scope">
          <el-switch
            v-model="scope.row.status"
            active-value="0"
            inactive-value="1"
            @change="handleStatusChange(scope.row)"
          />
        </template>
      </el-table-column> -->
      <el-table-column label="备注" prop="remark" align="center" show-overflow-tooltip />
      <el-table-column label="创建时间" prop="createTime" align="center" width="160" />
      <el-table-column label="操作" align="center" width="160" fixed="right">
        <template slot-scope="scope">
          <el-button size="mini" type="text" icon="el-icon-edit" @click="handleUpdate(scope.row)" v-hasPermi="['effi:restConfig:edit']">修改</el-button>
          <el-button size="mini" type="text" icon="el-icon-star-on" @click="handleSetDefault(scope.row)" v-hasPermi="['effi:restConfig:edit']" :disabled="scope.row.isDefault === '1'">设默认</el-button>
          <el-button size="mini" type="text" icon="el-icon-delete" style="color:#F56C6C" @click="handleDelete(scope.row)" v-hasPermi="['effi:restConfig:remove']">删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <pagination v-show="total > 0" :total="total" :page.sync="queryParams.pageNum" :limit.sync="queryParams.pageSize" @pagination="getList" />

    <!-- 新增/修改对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="520px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="100px">
        <el-form-item label="配置名称" prop="configName">
          <el-input v-model="form.configName" placeholder="请输入配置名称" />
        </el-form-item>
        <el-row>
          <el-col :span="12">
            <el-form-item label="上班开始" prop="workStart">
              <el-time-select
                v-model="form.workStart"
                :picker-options="{ start: '05:00', step: '00:30', end: '12:00' }"
                placeholder="选择上班开始时间"
                style="width:100%"
              />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="下班结束" prop="workEnd">
              <el-time-select
                v-model="form.workEnd"
                :picker-options="{ start: '15:00', step: '00:30', end: '23:00' }"
                placeholder="选择下班结束时间"
                style="width:100%"
              />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="12">
            <el-form-item label="午休开始" prop="restStart">
              <el-time-select
                v-model="form.restStart"
                :picker-options="{ start: '10:00', step: '00:15', end: '14:00' }"
                placeholder="选择午休开始"
                style="width:100%"
              />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="午休结束" prop="restEnd">
              <el-time-select
                v-model="form.restEnd"
                :picker-options="{ start: '11:30', step: '00:15', end: '15:00' }"
                placeholder="选择午休结束"
                style="width:100%"
              />
            </el-form-item>
          </el-col>
        </el-row>
        <el-form-item label="是否默认" prop="isDefault">
          <el-radio-group v-model="form.isDefault">
            <el-radio label="1">是</el-radio>
            <el-radio label="0">否</el-radio>
          </el-radio-group>
          <div style="color:#909399;font-size:12px;margin-top:4px;">设为默认后，分析页面将自动使用此配置</div>
        </el-form-item>
        <el-form-item label="状态" prop="status">
          <el-radio-group v-model="form.status">
            <el-radio label="0">正常</el-radio>
            <el-radio label="1">停用</el-radio>
          </el-radio-group>
        </el-form-item>
        <el-form-item label="备注" prop="remark">
          <el-input v-model="form.remark" type="textarea" :rows="2" placeholder="请输入备注" />
        </el-form-item>
      </el-form>

      <!-- 预览时间段 -->
      <div class="time-preview" v-if="form.workStart && form.workEnd">
        <el-divider content-position="left" style="margin:8px 0">时间段预览</el-divider>
        <div class="timeline">
          <span class="tl-item work">{{ form.workStart }}</span>
          <span class="tl-line"></span>
          <span v-if="form.restStart && form.restEnd">
            <span class="tl-item rest">{{ form.restStart }}</span>
            <span class="tl-line rest-line"></span>
            <span class="tl-item rest">{{ form.restEnd }}</span>
            <span class="tl-line"></span>
          </span>
          <span class="tl-item work">{{ form.workEnd }}</span>
        </div>
        <div class="timeline-legend">
          <span class="legend work">■ 工作时间</span>
          <span class="legend rest">■ 午休时间（排除）</span>
        </div>
      </div>

      <div slot="footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listRestConfig, getRestConfig, addRestConfig, updateRestConfig, delRestConfig } from '@/api/effi/restConfig'

export default {
  name: 'RestConfig',
  data() {
    return {
      loading: false,
      showSearch: true,
      ids: [],
      single: true,
      multiple: true,
      total: 0,
      configList: [],
      title: '',
      open: false,
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        configName: null,
        status: null
      },
      form: {},
      rules: {
        configName: [{ required: true, message: '请输入配置名称', trigger: 'blur' }],
        workStart:  [{ required: true, message: '请选择上班开始时间', trigger: 'change' }],
        workEnd:    [{ required: true, message: '请选择下班结束时间', trigger: 'change' }],
        restStart:  [{ required: true, message: '请选择午休开始时间', trigger: 'change' }],
        restEnd:    [{ required: true, message: '请选择午休结束时间', trigger: 'change' }]
      }
    }
  },
  created() {
    this.getList()
  },
  methods: {
    getList() {
      this.loading = true
      listRestConfig(this.queryParams).then(res => {
        this.configList = res.rows || []
        this.total = res.total || 0
        this.loading = false
      }).catch(() => { this.loading = false })
    },
    handleQuery() {
      this.queryParams.pageNum = 1
      this.getList()
    },
    resetQuery() {
      this.resetForm('queryForm')
      this.handleQuery()
    },
    handleSelectionChange(selection) {
      this.ids = selection.map(item => item.id)
      this.single = selection.length !== 1
      this.multiple = !selection.length
    },
    reset() {
      this.form = {
        id: null,
        configName: null,
        workStart: '08:00',
        workEnd: '18:00',
        restStart: '12:00',
        restEnd: '13:00',
        isDefault: '0',
        status: '0',
        remark: null
      }
      this.resetForm('form')
    },
    handleAdd() {
      this.reset()
      this.open = true
      this.title = '添加午休配置'
    },
    handleUpdate(row) {
      this.reset()
      const id = row.id || this.ids[0]
      getRestConfig(id).then(res => {
        this.form = res.data
        this.open = true
        this.title = '修改午休配置'
      })
    },
    handleSetDefault(row) {
      const config = { ...row, isDefault: '1' }
      updateRestConfig(config).then(() => {
        this.$modal.msgSuccess('已设为默认配置')
        this.getList()
      })
    },
    handleStatusChange(row) {
      updateRestConfig({ id: row.id, status: row.status }).then(() => {
        this.$modal.msgSuccess('状态已更新')
      }).catch(() => {
        row.status = row.status === '0' ? '1' : '0'
      })
    },
    cancel() {
      this.open = false
      this.reset()
    },
    submitForm() {
      this.$refs['form'].validate(valid => {
        if (!valid) return
        if (this.form.id) {
          updateRestConfig(this.form).then(() => {
            this.$modal.msgSuccess('修改成功')
            this.open = false
            this.getList()
          })
        } else {
          addRestConfig(this.form).then(() => {
            this.$modal.msgSuccess('新增成功')
            this.open = false
            this.getList()
          })
        }
      })
    },
    handleDelete(row) {
      const ids = row.id || this.ids
      this.$modal.confirm(`是否确认删除配置编号为"${ids}"的数据？`).then(() => {
        return delRestConfig(ids)
      }).then(() => {
        this.getList()
        this.$modal.msgSuccess('删除成功')
      }).catch(() => {})
    }
  }
}
</script>

<style scoped>
.time-preview {
  padding: 0 16px;
  margin-top: 4px;
}
.timeline {
  display: flex;
  align-items: center;
  margin: 8px 0 4px;
}
.tl-item {
  padding: 2px 8px;
  border-radius: 4px;
  font-size: 12px;
  font-weight: bold;
  white-space: nowrap;
}
.tl-item.work { background: #ecf5ff; color: #409EFF; }
.tl-item.rest { background: #fdf6ec; color: #E6A23C; }
.tl-line {
  flex: 1;
  height: 3px;
  background: #409EFF;
  min-width: 20px;
}
.tl-line.rest-line { background: #E6A23C; }
.timeline-legend {
  font-size: 12px;
  color: #909399;
  margin-top: 4px;
}
.legend { margin-right: 16px; }
.legend.work { color: #409EFF; }
.legend.rest { color: #E6A23C; }
</style>
