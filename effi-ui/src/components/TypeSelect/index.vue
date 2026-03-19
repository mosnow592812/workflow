<template>
  <el-select
    v-model="selectValue"
    :placeholder="placeholder"
    :multiple="multiple"
    :clearable="clearable"
    :disabled="disabled"
    :filterable="filterable"
    @change="handleChange"
    @focus="loadOptions"
  >
    <el-option
      v-for="item in typeOptions"
      :key="item.id"
      :label="item.title"
      :value="item.id"
    >
      <span style="float: left">{{ item.title }}</span>
      <span style="float: right; color: #8492a6; font-size: 13px">{{ item.effic }}米/小时</span>
    </el-option>
  </el-select>
</template>

<script>
import { listType, listTypeByTask, listTypeByWork, listTypeByProject } from '@/api/effi/type'

export default {
  name: 'TypeSelect',
  props: {
    // 绑定值
    value: {
      type: [Number, String, Array],
      default: null
    },
    // 占位符
    placeholder: {
      type: String,
      default: '请选择工种'
    },
    // 是否多选
    multiple: {
      type: Boolean,
      default: false
    },
    // 是否可清空
    clearable: {
      type: Boolean,
      default: true
    },
    // 是否禁用
    disabled: {
      type: Boolean,
      default: false
    },
    // 是否可搜索
    filterable: {
      type: Boolean,
      default: true
    },
    // 筛选类型：task-任务, work-工作, project-项目, all-全部
    filterType: {
      type: String,
      default: 'all'
    },
    // 筛选ID（任务ID/工作ID/项目ID）
    filterId: {
      type: [Number, String],
      default: null
    }
  },
  data() {
    return {
      typeOptions: [],
      selectValue: this.value
    }
  },
  watch: {
    value(val) {
      this.selectValue = val
    },
    filterId() {
      // 当筛选ID变化时，重新加载选项
      this.loadOptions()
    }
  },
  mounted() {
    this.loadOptions()
  },
  methods: {
    // 加载工种选项
    loadOptions() {
      // 根据筛选类型加载不同的数据
      if (this.filterType === 'task' && this.filterId) {
        // 根据任务ID筛选
        listTypeByTask(this.filterId).then(res => {
          this.typeOptions = res.rows || res.data || []
        })
      } else if (this.filterType === 'work' && this.filterId) {
        // 根据工作ID筛选
        listTypeByWork(this.filterId).then(res => {
          this.typeOptions = res.rows || res.data || []
        })
      } else if (this.filterType === 'project' && this.filterId) {
        // 根据项目ID筛选
        listTypeByProject(this.filterId).then(res => {
          this.typeOptions = res.rows || res.data || []
        })
      } else {
        // 获取全部工种
        listType({}).then(res => {
          this.typeOptions = res.rows || res.data || []
        })
      }
    },
    // 值改变时触发
    handleChange(value) {
      this.$emit('input', value)
      this.$emit('change', value)

      // 查找选中的工种对象
      if (this.multiple) {
        const selectedTypes = this.typeOptions.filter(item => value.includes(item.id))
        this.$emit('select', selectedTypes)
      } else {
        const selectedType = this.typeOptions.find(item => item.id === value)
        this.$emit('select', selectedType)
      }
    }
  }
}
</script>
