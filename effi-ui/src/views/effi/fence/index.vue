<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="围栏名称" prop="fenceName">
        <el-input
          v-model="queryParams.fenceName"
          placeholder="请输入围栏名称"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="类型" prop="shape">
        <el-select v-model="queryParams.shape" placeholder="请选择类型">
          <el-option
            v-for="(value, key, index) in shapeDict"
            :key="key"
            :label="value"
            :value="key"
          />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
        <el-button type="danger" icon="el-icon-plus" @click="goSync" size="mini">去同步</el-button>
      </el-form-item>
    </el-form>

    <!-- <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="primary"
          plain
          icon="el-icon-plus"
          size="mini"
          @click="handleAdd"
          v-hasPermi="['eiif:fence:add']"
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
          v-hasPermi="['eiif:fence:edit']"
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
          v-hasPermi="['eiif:fence:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['eiif:fence:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row> -->

    <el-table v-loading="loading" :data="fenceList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="序号" align="center" prop="id" />
      <el-table-column label="围栏名称" align="center" prop="fenceName" />
      <el-table-column label="围栏ID" align="center" prop="fenceId">
        <template slot-scope="scope">{{scope.row.fenceId}}</template>
      </el-table-column>
      <el-table-column label="数据" align="center" prop="fenceJson">
        <template slot-scope="scope">
          <el-button size="mini" type="text" @click="handleUpdate(scope.row)"
                     v-hasPermi="['workflow:fence:edit']">查看</el-button>
        </template>
      </el-table-column>
      <el-table-column label="面积(㎡)" align="center" prop="fenceArea">
        <template slot-scope="scope">
          <el-tag  :disable-transitions="true">
            {{scope.row.fenceArea}}平米
          </el-tag>
          <!-- <el-input
            class="input-new-tag"
            v-if="inputVisible"
            v-model="inputValue"
            ref="saveTagInput"
            size="small"
            @keyup.enter.native="handleInputConfirm"
          >
          </el-input>
          <el-button v-else class="button-new-tag" size="small" @click="showInput">填写</el-button> -->
        </template>
      </el-table-column>
      <el-table-column label="类型" align="center" prop="shape" width="180">
        <template slot-scope="scope">
          <span>{{ shapeDict[''+scope.row.shape] }}</span>
        </template>
      </el-table-column>
      <el-table-column label="用户ID" align="center" prop="userId" />
      <!-- <el-table-column label="验证类型" align="center" prop="validFlag" /> -->
      <!-- <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['eiif:fence:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['eiif:fence:remove']"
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

    <!-- 添加或修改围栏数据（图强）对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="800px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="120px">

        <el-form-item label="围栏名称" prop="fenceName">
          <el-input v-model="form.fenceName" disabled placeholder="请输入围栏名称" />
        </el-form-item>

        <el-form-item label="围栏ID" prop="fenceId">
          <el-input v-model="form.fenceId" disabled placeholder="请输入围栏ID" />
        </el-form-item>

        <el-form-item label="数据" prop="fenceJson">
          <!-- <el-input v-model="form.fenceJson" type="textarea" placeholder="请输入内容" /> -->
          <!-- <template slot-scope="scope"> -->
          <baidu-map :center="mapCenter" style="width: 480px;height: 360px;"
                     :zoom="mapParams.zoom" @ready="mapReady"
                     :scroll-wheel-zoom="mapParams.scrollWheelZoom"
                     class="bm-view">
            <bm-polygon
              :path="form.fenceJson"
              :stroke-color="mapParams.strokeColor"
              :fill-color="mapParams.fillColor"
              :stroke-weight="2"
            />
            <bm-navigation :anchor="mapParams.anchor"></bm-navigation>
          </baidu-map>
          <!-- </template> -->
        </el-form-item>
        <!--
                <el-form-item label="类型" prop="shape">
                    <el-select v-model="form.shape" placeholder="请选择类型">
                      <el-option
                          v-for="(value, key, index) in shapeDict"
                          :key="key"
                          :label="value"
                          :value="key"
                      />
                    </el-select>
                </el-form-item>


                <el-form-item label="用户ID" prop="userId">
                  <el-input v-model="form.userId" placeholder="请输入用户ID" />
                </el-form-item>

                <el-form-item label="验证类型" prop="validFlag">
                  <el-input v-model="form.validFlag" placeholder="请输入验证类型" />
                </el-form-item> -->
      </el-form>
      <!-- <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div> -->
    </el-dialog>
  </div>
</template>
<script>
import { listFence, getFence, delFence, addFence, updateFence  } from "@/api/effi/fence";

export default {
  name: "Fence",
  data() {
    return {
      mapCenter: {
        lng: 116.404,
        lat: 39.915
      }, // 初始中心点
      mapParams: {
        zoom: 16,
        strokeColor: '#ff0000',
        fillColor: '#FFC0CB',
        scrollWheelZoom: true, // 允许鼠标滚动缩放
        anchor:"BMAP_ANCHOR_TOP_RIGHT", // 缩放工具
      },
      inputVisible: false,
      inputValue: '',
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
      // 围栏数据（图强）表格数据
      fenceList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      shapeDict: {
        'circle': '圆形',
        'polygon': '多边形',
      },

      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        fenceName: null,
        fenceId: null,
        fenceJson: null,
        shape: null,
        userId: null,
        validFlag: null,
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
    handleClose(tag) {
      console.log(tag)
    },
    showInput() {
      this.inputVisible = true;
      // this.$nextTick(_ => {
      //   this.$refs.saveTagInput.$refs.input.focus();
      // });
    },
    handleInputConfirm() {
      let inputValue = this.inputValue;
      if (inputValue) {

      }
      this.inputVisible = false;
      this.inputValue = '';
    },
    /** 同步围栏数据*/
    goSync(){
      window.open("https://www.tuqiang.net/index.html","_blank");
    },
    /** 查询围栏数据（图强）列表 */
    getList() {
      this.loading = true;
      listFence(this.queryParams).then(response => {
        this.fenceList = response.rows;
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
        fenceName: null,
        fenceId: null,
        fenceJson: null,
        shape: null,
        userId: null,
        validFlag: null,
        createTime: null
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
      this.title = "添加围栏数据（图强）";
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const id = row.id || this.ids
      getFence(id).then(response => {
        var fenceArray = []
        JSON.parse(response.data.fenceJson).map(item=>{
          fenceArray.push({lat: item.lat,lng: item.lon})
        })
        console.log(fenceArray)
        this.form = {...response.data,fenceJson: fenceArray};
        this.mapCenter = { lat : fenceArray[0].lat,lng : fenceArray[0].lng }

        // this.form = response.data;
        // this.form.fenceJson = JSON.parse(response.data.fenceJson)
        console.log(this.form)
        console.log(this.mapCenter)
        this.open = true;
        this.title = "围栏数据（图强）";
      });
      this.adjustViewport();
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.id != null) {
            updateFence(this.form).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addFence(this.form).then(response => {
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
      this.$modal.confirm('是否确认删除围栏数据（图强）编号为"' + ids + '"的数据项？').then(function() {
        return delFence(ids);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('eiif/fence/export', {
        ...this.queryParams
      }, `fence_${new Date().getTime()}.xlsx`)
    },
    mapReady({
               BMap,
               map
             }) {
      this.BMap = BMap;
      this.map = map;
    },
    adjustViewport() {
      const points = this.form
        .flatMap(polygon => polygon.fenceJson)
        .map(point => new this.BMap.Point(point.lng, point.lat));

      const viewport = this.map.getViewport(points);
      console.log(viewport)
      this.map.centerAndZoom(
        new this.BMap.Point(viewport.fenceJson[0].lng, viewport.fenceJson[0].lat),
        viewport.zoom
      );
    }
  }
};
</script>
<style scoped>
.el-tag + .el-tag {
  margin-left: 10px;
}
.button-new-tag {
  margin-left: 10px;
  height: 32px;
  line-height: 30px;
  padding-top: 0;
  padding-bottom: 0;
}
.input-new-tag {
  width: 90px;
  margin-left: 10px;
  vertical-align: bottom;
}
</style>
