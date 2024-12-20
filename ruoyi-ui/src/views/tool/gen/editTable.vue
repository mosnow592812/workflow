<template>
  <div>
    <el-card>
      <el-tabs v-model="activeName">
        <el-tab-pane label="基本信息" name="basic">
          <basic-info-form ref="basicInfo" :info="info"/>
        </el-tab-pane>
        <el-tab-pane label="字段信息" name="columnInfo">
          <el-table ref="dragTable" :data="columns" row-key="columnId" :row-style="{height:'20px'}"
                    :cell-style="{padding:'2px'}"
                    style="font-size: 12px" :max-height="tableHeight">
            <el-table-column label="序号" type="index" min-width="5%" class-name="allowDrag"/>
            <el-table-column
              label="字段列名"
              prop="columnName"
              min-width="10%"
              :show-overflow-tooltip="true"
            />
            <el-table-column label="字段描述" min-width="10%">
              <template slot-scope="scope">
                <el-input v-model="scope.row.columnComment"></el-input>
              </template>
            </el-table-column>
            <el-table-column
              label="物理类型"
              prop="columnType"
              min-width="10%"
              :show-overflow-tooltip="true"
            />
            <el-table-column label="Java类型" min-width="11%">
              <template slot-scope="scope">
                <el-select v-model="scope.row.javaType">
                  <el-option label="Long" value="Long"/>
                  <el-option label="String" value="String"/>
                  <el-option label="Integer" value="Integer"/>
                  <el-option label="Double" value="Double"/>
                  <el-option label="BigDecimal" value="BigDecimal"/>
                  <el-option label="Date" value="Date"/>
                  <el-option label="Boolean" value="Boolean"/>
                </el-select>
              </template>
            </el-table-column>
            <el-table-column label="java属性" min-width="10%">
              <template slot-scope="scope">
                <el-input v-model="scope.row.javaField"></el-input>
              </template>
            </el-table-column>

            <el-table-column label="插入" min-width="5%">
              <template slot-scope="scope">
                <el-checkbox true-label="1" false-label="0" v-model="scope.row.isInsert"></el-checkbox>
              </template>
            </el-table-column>
            <el-table-column label="编辑" min-width="5%">
              <template slot-scope="scope">
                <el-checkbox true-label="1" false-label="0" v-model="scope.row.isEdit"></el-checkbox>
              </template>
            </el-table-column>
            <el-table-column label="列表" min-width="5%">
              <template slot-scope="scope">
                <el-checkbox true-label="1" false-label="0" v-model="scope.row.isList"></el-checkbox>
              </template>
            </el-table-column>
            <el-table-column label="查询" min-width="5%">
              <template slot-scope="scope">
                <el-checkbox true-label="1" false-label="0" v-model="scope.row.isQuery"></el-checkbox>
              </template>
            </el-table-column>
            <el-table-column label="查询方式" min-width="10%">
              <template slot-scope="scope">
                <el-select v-model="scope.row.queryType">
                  <el-option label="=" value="EQ"/>
                  <el-option label="!=" value="NE"/>
                  <el-option label=">" value="GT"/>
                  <el-option label=">=" value="GTE"/>
                  <el-option label="<" value="LT"/>
                  <el-option label="<=" value="LTE"/>
                  <el-option label="LIKE" value="LIKE"/>
                  <el-option label="BETWEEN" value="BETWEEN"/>
                </el-select>
              </template>
            </el-table-column>
            <el-table-column label="必填" min-width="5%">
              <template slot-scope="scope">
                <el-checkbox true-label="1" false-label="0" v-model="scope.row.isRequired"></el-checkbox>
              </template>
            </el-table-column>
            <el-table-column label="显示类型" min-width="12%">
              <template slot-scope="scope">
                <el-select v-model="scope.row.htmlType">
                  <el-option label="文本框" value="input"/>
                  <el-option label="文本域" value="textarea"/>
                  <el-option label="下拉框" value="select"/>
                  <el-option label="单选框" value="radio"/>
                  <el-option label="复选框" value="checkbox"/>
                  <el-option label="时间控件" value="timePicker"/>
                  <el-option label="日期控件" value="datetime"/>
                  <el-option label="图片上传" value="imageUpload"/>
                  <el-option label="文件上传" value="fileUpload"/>
                  <el-option label="富文本控件" value="editor"/>
                </el-select>
              </template>
            </el-table-column>
            <el-table-column label="字典类型" min-width="12%">
              <template slot-scope="scope">
                <el-select v-model="scope.row.dictType" clearable filterable placeholder="请选择">
                  <el-option
                    v-for="dict in dictOptions"
                    :key="dict.dictType"
                    :label="dict.dictName"
                    :value="dict.dictType">
                    <span style="float: left">{{ dict.dictName }}</span>
                    <span style="float: right; color: #8492a6; font-size: 13px">{{ dict.dictType }}</span>
                  </el-option>
                </el-select>
              </template>
            </el-table-column>
            <el-table-column label="表关联" min-width="8%">
              <template slot-scope="scope">
                <el-button :type="scope.row.relationJson?'danger':''" size="mini" icon="el-icon-connection" @click="openRelDialog(scope.row)"
                           plain></el-button>
              </template>
            </el-table-column>
          </el-table>
        </el-tab-pane>
        <el-tab-pane label="生成信息" name="genInfo">
          <gen-info-form ref="genInfo" :info="info" :tables="tables" :menus="menus"/>
        </el-tab-pane>
      </el-tabs>
      <el-form label-width="100px">
        <el-form-item style="text-align: center;margin-left:-100px;margin-top:10px;">
          <el-button type="primary" @click="submitForm()">提交</el-button>
          <el-button @click="close()">返回</el-button>
        </el-form-item>
      </el-form>
    </el-card>

    <el-dialog v-bind="$attrs" :visible.sync="dialogVisible" v-on="$listeners" @close="onClose"
               title="表关联">
      <el-form ref="elForm" :model="formData" :rules="rules" size="medium" label-width="100px">
        <el-row>

          <el-col :span="11">
            <el-form-item label="关联表" prop="relationTable">
              <el-select v-model="formData.relationTable" placeholder="请选择关联表" @change="subSelectChange" clearable
                         :style="{width: '100%'}">
                <el-option
                  v-for="(table, index) in this.tables"
                  :key="index"
                  :label="table.tableName + '：' + table.tableComment"
                  :value="table.tableName"
                ></el-option>
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="8">
            <el-form-item label="关联字段" prop="relationColumn">
              <el-select v-model="formData.relationColumn" placeholder="请选择关联字段" clearable :style="{width: '100%'}">
                <el-option
                  v-for="(column, index) in this.subColumns"
                  :key="index"
                  :label="column.columnName + '：' + column.columnComment"
                  :value="column.columnName"
                ></el-option>
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="3">
            <el-form-item label="选项类型">
              <el-radio-group v-model="formData.checkType">
                <el-radio label="1">单选</el-radio>
                <el-radio label="2">多选</el-radio>
              </el-radio-group>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row v-for="(rel, ii) in formData.relationArr" :key="'rel_'+ii">
          <el-col :span="8">
            <el-form-item label="显示字段" :prop="'relationArr.'+ii+'.showColumn'" :rules="rules.showColumn">
              <el-select v-model="rel.showColumn" placeholder="请选择显示字段" clearable :style="{width: '100%'}" @change="changeShowColumn(ii, $event)" >
                <el-option
                  v-for="(column, index) in subColumns"
                  :key="index"
                  :label="column.columnName + '：' + column.columnComment"
                  :value="column.columnName"
                ></el-option>
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="8">
            <el-form-item label="显示标题" :prop="'relationArr.'+ii+'.showLabel'" :rules="rules.showLabel">
              <el-input v-model="formData.relationArr[ii].showLabel" placeholder="请输入英文" clearable :style="{width: '100%'}">
              </el-input>
            </el-form-item>
          </el-col>
          <el-col :span="6">
            <el-form-item label="别名" :prop="'relationArr.'+ii+'.aliasName'" :rules="rules.aliasName">
              <el-input v-model="formData.relationArr[ii].aliasName" placeholder="请输入英文" clearable :style="{width: '100%'}">
              </el-input>
            </el-form-item>
          </el-col>
          <el-col v-if="ii != 0" :span="2" :style="{padding: '2px'}">
            <el-button type="danger" size="mini" icon="el-icon-close" @click="removeShowColumn(ii)" circle></el-button>
          </el-col>
        </el-row>
        <el-row>
          <el-col>
            <el-button type="primary" @click="addShowColumn" icon="el-icon-plus" size="medium"> 添加关联显示</el-button>
          </el-col>
        </el-row>
      </el-form>
      <div slot="footer">
        <el-button type="danger" @click="deleteRelation">删除关联</el-button>
        <el-button @click="onClose">取消</el-button>
        <el-button type="primary" @click="handleConfirm">确定</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import {getGenTable, updateGenTable} from "@/api/tool/gen";
import {optionselect as getDictOptionselect} from "@/api/system/dict/type";
import {listMenu as getMenuTreeselect} from "@/api/system/menu";
import basicInfoForm from "./basicInfoForm";
import genInfoForm from "./genInfoForm";
import Sortable from 'sortablejs'

export default {
  name: "GenEdit",
  components: {
    basicInfoForm,
    genInfoForm
  },
  data() {
    return {
      // 选中选项卡的 name
      activeName: "columnInfo",
      // 表格的高度
      tableHeight: document.documentElement.scrollHeight - 245 + "px",
      // 表信息
      tables: [],
      // 表列信息
      columns: [],
      // 字典信息
      dictOptions: [],
      // 菜单信息
      menus: [],
      // 表详细信息
      info: {},

      // 表关联 ---------
      relationColumn: {}, // 当前编辑表行
      dialogVisible: false,
      formData: {
        relationTable: undefined,
        relationColumn: undefined,
        checkType: 1,
        relationArr: [{showColumn: null, aliasName: null, showLabel: null}]
      },
      rules: {
        relationTable: [{
          required: true,
          message: '请选择关联表',
          trigger: 'change'
        }],
        relationColumn: [{
          required: true,
          message: '请选择关联字段',
          trigger: 'change'
        }],
        showColumn: [{
          required: true,
          message: '请选择显示字段',
          trigger: 'change'
        }],
        aliasName: [{
          required: true,
          message: '请输入别名',
          trigger: 'blur'
        }],
        showLabel: [{
          required: true,
          message: '请输入显示标题',
          trigger: 'blur'
        }],
      },
      subColumns: [],
    };
  },
  created() {
    const tableId = this.$route.params && this.$route.params.tableId;
    if (tableId) {
      // 获取表详细信息
      getGenTable(tableId).then(res => {
        this.columns = res.data.rows;
        this.info = res.data.info;
        this.tables = res.data.tables;
      });
      /** 查询字典下拉列表 */
      getDictOptionselect().then(response => {
        this.dictOptions = response.data;
      });
      /** 查询菜单下拉列表 */
      getMenuTreeselect().then(response => {
        this.menus = this.handleTree(response.data, "menuId");
      });
    }
  },
  watch: {
    'formData.relationTable': function (val) {
      this.setSubTableColumns(val);
    }
  },
  methods: {
    /** 提交按钮 */
    submitForm(unClose) {
      const basicForm = this.$refs.basicInfo.$refs.basicInfoForm;
      const genForm = this.$refs.genInfo.$refs.genInfoForm;
      Promise.all([basicForm, genForm].map(this.getFormPromise)).then(res => {
        const validateResult = res.every(item => !!item);
        if (validateResult) {
          const genTable = Object.assign({}, basicForm.model, genForm.model);
          genTable.columns = this.columns;
          genTable.params = {
            treeCode: genTable.treeCode,
            treeName: genTable.treeName,
            treeParentCode: genTable.treeParentCode,
            parentMenuId: genTable.parentMenuId
          };
          updateGenTable(genTable).then(res => {
            this.$modal.msgSuccess(res.msg);
            if (res.code === 200) {
              if (!unClose)
                this.close();
            }
          });
        } else {
          this.$modal.msgError("表单校验未通过，请重新检查提交内容");
        }
      });
    },
    getFormPromise(form) {
      return new Promise(resolve => {
        form.validate(res => {
          resolve(res);
        });
      });
    },
    /** 关闭按钮 */
    close() {
      const obj = {path: "/tool/gen", query: {t: Date.now(), pageNum: this.$route.query.pageNum}};
      this.$tab.closeOpenPage(obj);
    },

    // 表关联
    /** 选择子表名触发 */
    subSelectChange(value) {
      this.formData.relationColumn = '';
    },
    /** 设置关联外键 */
    setSubTableColumns(value) {
      for (let item in this.tables) {
        const name = this.tables[item].tableName;
        if (value === name) {
          this.subColumns = this.tables[item].columns;
          break;
        }
      }
    },
    openRelDialog(tabCol) {
      this.relationColumn = tabCol;
      this.dialogVisible = true;
      let relationJsonStr = tabCol.relationJson;
      if (relationJsonStr) {
        let relationJson = JSON.parse(relationJsonStr);
        this.formData.relationTable = relationJson.relationTable;
        this.subSelectChange(relationJson.relationTable);
        this.formData.relationColumn = relationJson.relationColumn;
        this.formData.checkType = relationJson.checkType;
        this.formData.relationArr = relationJson.relationArr;
      }
    },
    onClose() {
      this.$refs['elForm'].resetFields()
      this.dialogVisible = false;
      this.formData.relationArr = [{}];
      this.formData.checkType = 1;
      // this.formData = {};
    },
    closeDialog() {
      this.$emit('update:visible', false)
    },
    handleConfirm() {
      this.$refs['elForm'].validate(valid => {
        if (!valid) return
        let formDataObj = JSON.parse(JSON.stringify(this.formData));
        this.relationColumn.relationJson = JSON.stringify(formDataObj);
        this.submitForm(true);
        this.onClose();
      })
    },
    addShowColumn() {
      this.formData.relationArr.push({});
    },
    removeShowColumn(index) {
      this.formData.relationArr.splice(index)
    },
    deleteRelation() {
      this.relationColumn.relationJson = '';
      this.submitForm(true);
      this.onClose();
    },
    changeShowColumn(index, val) {
      let selCol = this.subColumns.find(function(item){
        return item.columnName === val;
      })
      this.formData.relationArr[index].aliasName = selCol.javaField;
      this.formData.relationArr[index].showLabel = selCol.columnComment;
    }
  },
  mounted() {
    const el = this.$refs.dragTable.$el.querySelectorAll(".el-table__body-wrapper > table > tbody")[0];
    const sortable = Sortable.create(el, {
      handle: ".allowDrag",
      onEnd: evt => {
        const targetRow = this.columns.splice(evt.oldIndex, 1)[0];
        this.columns.splice(evt.newIndex, 0, targetRow);
        for (let index in this.columns) {
          this.columns[index].sort = parseInt(index) + 1;
        }
      }
    });
  },


};
</script>
