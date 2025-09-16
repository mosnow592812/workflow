<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="设备名称" prop="deviceName">
        <el-input
          v-model="queryParams.deviceName"
          placeholder="请输入设备名称"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="行程开始时间" prop="startTime">
        <el-date-picker clearable
                        v-model="queryParams.startTime"
                        type="date"
                        value-format="yyyy-MM-dd"
                        placeholder="请选择行程开始时间">
        </el-date-picker>
      </el-form-item>
      <el-form-item label="行程结束时间" prop="endTime">
        <el-date-picker clearable
                        v-model="queryParams.endTime"
                        type="date"
                        value-format="yyyy-MM-dd"
                        placeholder="请选择行程结束时间">
        </el-date-picker>
      </el-form-item>
      <el-form-item label="开始地址" prop="startAddr">
        <el-input
          v-model="queryParams.startAddr"
          placeholder="请输入开始地址"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="结束地址" prop="endAddr">
        <el-input
          v-model="queryParams.endAddr"
          placeholder="请输入结束地址"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="danger"
          icon="el-icon-plus"
          size="mini"
          @click="handleAdd"
          v-hasPermi="['effi:traTrip:add']"
        >同步</el-button>
      </el-col>
      <!-- <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="el-icon-delete"
          size="mini"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['effi:traTrip:remove']"
        >删除</el-button>
      </el-col> -->
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['effi:traTrip:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="traTripList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="编号" align="center" prop="id" width="50"/>
      <!-- <el-table-column label="途强ID" align="center" prop="tqId" /> -->
      <el-table-column label="设备码" align="center" prop="imei" />
      <el-table-column label="设备名称" align="center" prop="deviceName" >
        <template slot-scope="scope">
          <el-tooltip class="item" effect="dark" :content="scope.row.deviceName" placement="right-end">
            <el-tag type="success" size="mini"
                  hit>{{scope.row.deviceName}}</el-tag>
          </el-tooltip>
        </template>
      </el-table-column>
      <el-table-column label="行程开始时间" align="center" prop="startTime" width="100" />
      <el-table-column label="行程结束时间" align="center" prop="endTime" width="100" />
      <el-table-column label="开始地址" align="center" prop="startAddr" >
        <template slot-scope="scope">
          <el-tooltip class="item" effect="dark" :content="scope.row.startAddr" placement="right-end">
            <div>{{scope.row.startAddr}}</div>
          </el-tooltip>
        </template>
      </el-table-column>
      <el-table-column label="结束地址" align="center" prop="endAddr" >
        <template slot-scope="scope">
          <el-tooltip class="item" effect="dark" :content="scope.row.endAddr" placement="right-end">
            <div>{{scope.row.endAddr}}</div>
          </el-tooltip>
        </template>
      </el-table-column>
      <!-- <el-table-column label="起始纬度" align="center" prop="startLatitude" />
      <el-table-column label="起始经度" align="center" prop="startLongitude" />
      <el-table-column label="结束纬度" align="center" prop="endLatitude" />
      <el-table-column label="结束经度" align="center" prop="endLongitude" /> -->
      <el-table-column label="最高速度(km/h)" align="center" prop="highestSpeed" width="80"/>
      <el-table-column label="平均速度(km/h)" align="center" prop="averageSpeed" width="80"/>
      <el-table-column label="总行程(km)" align="center" prop="mileage" width="100"/>
      <el-table-column label="总时间" align="center" prop="totalTime" width="100" />
<!--      <el-table-column label="操作" align="center" class-name="small-padding" width="80">-->
<!--        <template slot-scope="scope">-->
<!--          <el-button-->
<!--            size="mini"-->
<!--            type="text"-->
<!--            icon="el-icon-edit"-->
<!--            @click="handleUpdate(scope.row)"-->
<!--            v-hasPermi="['effi:traTrip:edit']"-->
<!--          >轨迹</el-button>-->
<!--        </template>-->
<!--      </el-table-column>-->
    </el-table>

    <pagination
      v-show="total>0"
      :total="total"
      :page.sync="queryParams.pageNum"
      :limit.sync="queryParams.pageSize"
      @pagination="getList"
    />
    <el-dialog :title="title" :visible.sync="open" width="800px" append-to-body>
      <template>
        <!-- 控制按钮 -->
        <bm-control>
          <el-button type="primary" size="mini" @click="addZoom(19)">缩放至最大</el-button>
          <el-button type="primary" size="mini" @click="addZoom(10)">还原</el-button>
          <el-button type="primary" size="mini" @click="addZoom(3)">最小</el-button>
          <el-button type="danger" :icon="mapControl.tooglePlayIcon"
                     size="mini" @click="tooglePlay()">播放</el-button>
          <div class="block">
            <span class="demonstration">速度</span>
            <el-slider v-model="mapControl.speed" :step="1000"
                       show-stops :max="mapControl.max"></el-slider>
          </div>
        </bm-control>
        <!-- 地图 -->
        <baidu-map :center="mapCenter" style="width: 100%;height: 360px;"
                   :zoom="mapParams.zoom" @ready="mapReady"
                   :scroll-wheel-zoom="mapParams.scrollWheelZoom"
                   @zoomend="syncZoom" class="bm-view">
          <bm-driving
            start="北京市丰台区方庄地铁站"
            end="北京市东城区左安门内大街10号,宇翔电子大院"
            :panel="false"
            :autoViewport="true"></bm-driving>
          <bml-lushu
            :path="path"
            :icon="icon"
            :play="play"
            :rotation="true">
          </bml-lushu>
          <!-- <bm-polygon
            :path="form.fenceJson"
            :stroke-color="mapParams.strokeColor"
            :fill-color="mapParams.fillColor"
            :stroke-weight="2"
          />
        <bm-navigation :anchor="mapParams.anchor"></bm-navigation> -->
        </baidu-map>
      </template>
    </el-dialog>
  </div>
</template>
<script>
import { listTra_trip, getTra_trip, delTra_trip, addTra_trip, updateTra_trip  } from "@/api/effi/tra_trip";
import { BMap,BmlLushu} from 'vue-baidu-map'

export default {
  components: {
    BMap,BmlLushu
  },
  name: "Tra_trip",
  data() {
    return {
      play: false,
      path: [],
      icon: {
        url: 'http://api.map.baidu.com/library/LuShu/1.2/examples/car.png',
        size: {width: 52, height: 26},
        opts: {anchor: {width: 27, height:13}}
      },
      markerPoint: {
        lng: 116.429785,
        lat: 39.880715
      },
      makerParams: {
        label : 'AAAAAAAAAAAA'
      },
      mapCenter: {
        lng: 116.629128,
        lat: 40.192243
      }, // 初始中心点
      mapParams: {
        zoom: 10,
        strokeColor: '#ff0000',
        fillColor: '#FFC0CB',
        scrollWheelZoom: true, // 允许鼠标滚动缩放
        anchor:"BMAP_ANCHOR_TOP_RIGHT", // 缩放工具
      },
      mapControl: {
        play: false,
        tooglePlayIcon: 'el-icon-video-play',
        speed: 0,
        max: 5000
      },
      // 遮罩层
      loading: true,
      // 选中数组
      ids: [],
      // 子表选中数据
      checkedEffiTqDevices: [],
      // 非单个禁用
      single: true,
      // 非多个禁用
      multiple: true,
      // 显示搜索条件
      showSearch: true,
      // 总条数
      total: 0,
      // 工牌行程数据表格数据
      traTripList: [],
      // 用户列（图强）表格数据
      effiTqDevicesList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,

      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        tqId: null,
        imei: null,
        deviceName: null,
        startTime: null,
        endTime: null,
        startAddr: null,
        endAddr: null,
        startLatitude: null,
        startLongitude: null,
        endLatitude: null,
        endLongitude: null,
        highestSpeed: null,
        averageSpeed: null,
        mileage: null,
        totalTime: null,
        totalLocNum: null,
        type: null,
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
    tooglePlay(){
      this.mapControl.play = !this.mapControl.play
      this.mapControl.tooglePlayIcon = this.mapControl.play ? 'el-icon-video-pause' : 'el-icon-video-play'
      // var pt = this.mapPoint
      console.log(this.map.mapPoint)
    },
    addZoom(num){
      this.mapParams.zoom = num
    },
    handleSearchComplete (res) {
      this.path = [{"lng":116.432812,"lat":39.865412},{"lng":116.432818,"lat":39.865717},{"lng":116.432818,"lat":39.865717},{"lng":116.432935,"lat":39.865997},{"lng":116.432935,"lat":39.865997},{"lng":116.432935,"lat":39.865997},{"lng":116.432935,"lat":39.865997},{"lng":116.432935,"lat":39.865997},{"lng":116.432935,"lat":39.865997},{"lng":116.432935,"lat":39.865997},{"lng":116.432935,"lat":39.865997},{"lng":116.432935,"lat":39.865997},{"lng":116.432935,"lat":39.865997},{"lng":116.432935,"lat":39.865997},{"lng":116.432935,"lat":39.865997},{"lng":116.432907,"lat":39.86645},{"lng":116.433012,"lat":39.866853},{"lng":116.433012,"lat":39.866853},{"lng":116.433012,"lat":39.866853},{"lng":116.433028,"lat":39.867373},{"lng":116.433035,"lat":39.867775},{"lng":116.433035,"lat":39.867775},{"lng":116.433235,"lat":39.868525},{"lng":116.433235,"lat":39.868525},{"lng":116.433385,"lat":39.869467},{"lng":116.433223,"lat":39.870005},{"lng":116.433223,"lat":39.870005},{"lng":116.433223,"lat":39.870005},{"lng":116.433352,"lat":39.871482},{"lng":116.433483,"lat":39.872252},{"lng":116.433483,"lat":39.872252},{"lng":116.433543,"lat":39.87305},{"lng":116.43349,"lat":39.873388},{"lng":116.43324,"lat":39.874622},{"lng":116.43324,"lat":39.874622},{"lng":116.432567,"lat":39.875398},{"lng":116.431522,"lat":39.876365},{"lng":116.431522,"lat":39.876365},{"lng":116.429843,"lat":39.877958},{"lng":116.428832,"lat":39.87897},{"lng":116.428832,"lat":39.87897},{"lng":116.428832,"lat":39.87897},{"lng":116.428832,"lat":39.87897},{"lng":116.428832,"lat":39.87897},{"lng":116.428832,"lat":39.87897},{"lng":116.428832,"lat":39.87897},{"lng":116.428832,"lat":39.87897},{"lng":116.428832,"lat":39.87897},{"lng":116.428832,"lat":39.87897},{"lng":116.428832,"lat":39.87897},{"lng":116.428832,"lat":39.87897},{"lng":116.428832,"lat":39.87897},{"lng":116.428832,"lat":39.87897},{"lng":116.428648,"lat":39.879317},{"lng":116.428648,"lat":39.879317},{"lng":116.428532,"lat":39.879737},{"lng":116.428532,"lat":39.879737},{"lng":116.428918,"lat":39.879938},{"lng":116.428918,"lat":39.879938},{"lng":116.429105,"lat":39.88032},{"lng":116.429105,"lat":39.88032},{"lng":116.429502,"lat":39.880575},{"lng":116.429502,"lat":39.880575},{"lng":116.429357,"lat":39.880268},{"lng":116.429357,"lat":39.880268},{"lng":116.42971,"lat":39.880508},{"lng":116.42971,"lat":39.880508},{"lng":116.429785,"lat":39.880715},{"lng":116.429785,"lat":39.880715},{"lng":116.429785,"lat":39.880715}]
    },
    mapReady({
               BMap,
               map
             }) {
      this.BMap = BMap;
      this.map = map;
      this.adjustViewport();
    },
    adjustViewport() {
      this.path = [{"lng":116.432812,"lat":39.865412},{"lng":116.432818,"lat":39.865717},{"lng":116.432818,"lat":39.865717},{"lng":116.432935,"lat":39.865997},{"lng":116.432935,"lat":39.865997},{"lng":116.432935,"lat":39.865997},{"lng":116.432935,"lat":39.865997},{"lng":116.432935,"lat":39.865997},{"lng":116.432935,"lat":39.865997},{"lng":116.432935,"lat":39.865997},{"lng":116.432935,"lat":39.865997},{"lng":116.432935,"lat":39.865997},{"lng":116.432935,"lat":39.865997},{"lng":116.432935,"lat":39.865997},{"lng":116.432935,"lat":39.865997},{"lng":116.432907,"lat":39.86645},{"lng":116.433012,"lat":39.866853},{"lng":116.433012,"lat":39.866853},{"lng":116.433012,"lat":39.866853},{"lng":116.433028,"lat":39.867373},{"lng":116.433035,"lat":39.867775},{"lng":116.433035,"lat":39.867775},{"lng":116.433235,"lat":39.868525},{"lng":116.433235,"lat":39.868525},{"lng":116.433385,"lat":39.869467},{"lng":116.433223,"lat":39.870005},{"lng":116.433223,"lat":39.870005},{"lng":116.433223,"lat":39.870005},{"lng":116.433352,"lat":39.871482},{"lng":116.433483,"lat":39.872252},{"lng":116.433483,"lat":39.872252},{"lng":116.433543,"lat":39.87305},{"lng":116.43349,"lat":39.873388},{"lng":116.43324,"lat":39.874622},{"lng":116.43324,"lat":39.874622},{"lng":116.432567,"lat":39.875398},{"lng":116.431522,"lat":39.876365},{"lng":116.431522,"lat":39.876365},{"lng":116.429843,"lat":39.877958},{"lng":116.428832,"lat":39.87897},{"lng":116.428832,"lat":39.87897},{"lng":116.428832,"lat":39.87897},{"lng":116.428832,"lat":39.87897},{"lng":116.428832,"lat":39.87897},{"lng":116.428832,"lat":39.87897},{"lng":116.428832,"lat":39.87897},{"lng":116.428832,"lat":39.87897},{"lng":116.428832,"lat":39.87897},{"lng":116.428832,"lat":39.87897},{"lng":116.428832,"lat":39.87897},{"lng":116.428832,"lat":39.87897},{"lng":116.428832,"lat":39.87897},{"lng":116.428832,"lat":39.87897},{"lng":116.428648,"lat":39.879317},{"lng":116.428648,"lat":39.879317},{"lng":116.428532,"lat":39.879737},{"lng":116.428532,"lat":39.879737},{"lng":116.428918,"lat":39.879938},{"lng":116.428918,"lat":39.879938},{"lng":116.429105,"lat":39.88032},{"lng":116.429105,"lat":39.88032},{"lng":116.429502,"lat":39.880575},{"lng":116.429502,"lat":39.880575},{"lng":116.429357,"lat":39.880268},{"lng":116.429357,"lat":39.880268},{"lng":116.42971,"lat":39.880508},{"lng":116.42971,"lat":39.880508},{"lng":116.429785,"lat":39.880715},{"lng":116.429785,"lat":39.880715},{"lng":116.429785,"lat":39.880715}]
      // const points = this.form
      // 	.flatMap(polygon => polygon.fenceJson)
      // 	.map(point => new this.BMap.Point(point.lng, point.lat));

      // const viewport = this.map.getViewport(points);
      // console.log(viewport)
      // this.map.centerAndZoom(
      // 	new this.BMap.Point(viewport.fenceJson[0].lng, viewport.fenceJson[0].lat),
      // 	viewport.zoom
      // );
    },
    syncZoom(e){
      // const {lng, lat} = e.target.getCenter()
      //       this.mapCenter.lng = lng
      //       this.mapCenter.lat = lat
      //       this.zoom = e.target.getZoom()
    },
    /** 查询工牌行程数据列表 */
    getList() {
      this.loading = true;
      listTra_trip(this.queryParams).then(response => {
        this.traTripList = response.rows;
        response.rows.forEach(r=>{
          r.totalTime = Math.floor(r.totalTime / 3600).toString().padStart(2, '0') +':'+Math.floor((r.totalTime % 3600) / 60).toString().padStart(2, '0') +':'+ (r.totalTime % 60).toString().padStart(2, '0')
        })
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
      this.play = false
      this.form = {
        id: null,
        tqId: null,
        imei: null,
        deviceName: null,
        createTime: null,
        startTime: null,
        endTime: null,
        startAddr: null,
        endAddr: null,
        startLatitude: null,
        startLongitude: null,
        endLatitude: null,
        endLongitude: null,
        highestSpeed: null,
        averageSpeed: null,
        mileage: null,
        totalTime: null,
        totalLocNum: null,
        type: null,
        updateTime: null
      };
      this.effiTqDevicesList = [];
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
      this.title = "添加工牌行程数据";
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const id = row.id || this.ids
      getTra_trip(id).then(response => {
        this.form = response.data;
        this.effiTqDevicesList = response.data.effiTqDevicesList;
        this.open = true;
        this.title = "修改工牌行程数据";
      });
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          this.form.effiTqDevicesList = this.effiTqDevicesList;
          if (this.form.id != null) {
            updateTra_trip(this.form).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addTra_trip(this.form).then(response => {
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
      this.$modal.confirm('是否确认删除工牌行程数据编号为"' + ids + '"的数据项？').then(function() {
        return delTra_trip(ids);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
    /** 用户列（图强）序号 */
    rowEffiTqDevicesIndex({ row, rowIndex }) {
      row.index = rowIndex + 1;
    },
    /** 用户列（图强）添加按钮操作 */
    handleAddEffiTqDevices() {
      let obj = {};
      obj.deviceName = "";
      obj.userId = "";
      obj.importTime = "";
      obj.expirationTime = "";
      obj.activationTime = "";
      this.effiTqDevicesList.push(obj);
    },
    /** 用户列（图强）删除按钮操作 */
    handleDeleteEffiTqDevices() {
      if (this.checkedEffiTqDevices.length == 0) {
        this.$modal.msgError("请先选择要删除的用户列（图强）数据");
      } else {
        const effiTqDevicesList = this.effiTqDevicesList;
        const checkedEffiTqDevices = this.checkedEffiTqDevices;
        this.effiTqDevicesList = effiTqDevicesList.filter(function(item) {
          return checkedEffiTqDevices.indexOf(item.index) == -1
        });
      }
    },
    /** 复选框选中数据 */
    handleEffiTqDevicesSelectionChange(selection) {
      this.checkedEffiTqDevices = selection.map(item => item.index)
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('effi/tra_trip/export', {
        ...this.queryParams
      }, `traTrip_${new Date().getTime()}.xlsx`)
    }
  }
};
</script>
<style scoped>
. BMap_cpyCtrl {display: none;}
. anchorBL{display:none;}
</style>
