<template>
  <el-dialog
    title="关联工种"
    :visible.sync="visible"
    width="600px"
    append-to-body
    @close="handleClose"
  >
    <el-form ref="form" :model="form" label-width="100px">
      <el-form-item label="关联类型">
        <el-tag :type="relationTypeTag">{{ relationTypeText }}</el-tag>
      </el-form-item>

      <el-form-item label="关联对象">
        <el-input v-model="relationName" disabled />
      </el-form-item>

      <el-form-item label="选择工种" required>
        <el-transfer
          v-model="selectedTypes"
          :data="allTypes"
          :titles="['可选工种', '已选工种']"
          :props="{
            key: 'id',
            label: 'title'
          }"
          filterable
          :filter-placeholder="'搜索工种'"
        >
          <span slot-scope="{ option }">
            {{ option.title }}
            <span style="color: #8492a6; font-size: 12px">({{ option.effic }}米/h)</span>
          </span>
        </el-transfer>
      </el-form-item>
    </el-form>

    <div slot="footer" class="dialog-footer">
      <el-button @click="handleClose">取 消</el-button>
      <el-button type="primary" :loading="submitLoading" @click="handleSubmit">确 定</el-button>
    </div>
  </el-dialog>
</template>

<script>
import { listType } from '@/api/effi/effi_type'
import { batchBindTypes, listTypeRelation } from '@/api/effi/typeRelation'

export default {
  name: 'TypeRelationDialog',
  data() {
    return {
      visible: false,
      submitLoading: false,
      form: {
        relationType: '', // task, work, project
        relationId: null,
        relationName: ''
      },
      allTypes: [],
      selectedTypes: []
    }
  },
  computed: {
    relationName() {
      return this.form.relationName || '未命名'
    },
    relationTypeText() {
      const map = {
        'task': '任务',
        'work': '工作',
        'project': '项目'
      }
      return map[this.form.relationType] || '未知'
    },
    relationTypeTag() {
      const map = {
        'task': 'success',
        'work': 'warning',
        'project': 'primary'
      }
      return map[this.form.relationType] || 'info'
    }
  },
  methods: {
    // 打开对话框
    open(relationType, relationId, relationName) {
      this.visible = true
      this.form = {
        relationType,
        relationId,
        relationName
      }

      // 加载所有工种
      this.loadAllTypes()

      // 加载已选工种
      this.loadSelectedTypes()
    },

    // 加载所有工种
    loadAllTypes() {
      listType({}).then(res => {
        this.allTypes = (res.rows || res.data || []).map(item => ({
          id: item.id,
          title: item.title,
          effic: item.effic
        }))
      })
    },

    // 加载已选工种
    loadSelectedTypes() {
      const query = {
        relationType: this.form.relationType,
        relationId: this.form.relationId
      }

      listTypeRelation(query).then(res => {
        const list = res.rows || res.data || []
        this.selectedTypes = list.map(item => item.typeId)
      })
    },

    // 提交
    handleSubmit() {
      if (this.selectedTypes.length === 0) {
        this.$message.warning('请至少选择一个工种')
        return
      }

      this.submitLoading = true

      const data = {
        relationType: this.form.relationType,
        relationId: this.form.relationId,
        typeIds: this.selectedTypes
      }

      batchBindTypes(data).then(res => {
        this.$message.success('关联成功')
        this.$emit('success')
        this.handleClose()
      }).finally(() => {
        this.submitLoading = false
      })
    },

    // 关闭对话框
    handleClose() {
      this.visible = false
      this.selectedTypes = []
      this.allTypes = []
    }
  }
}
</script>

<style scoped>
::v-deep .el-transfer-panel {
  width: 250px;
}
</style>
