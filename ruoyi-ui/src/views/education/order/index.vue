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
      <el-form-item label="兑换码" prop="exchangeCode">
        <el-input
          v-model="queryParams.exchangeCode"
          placeholder="请输入兑换码"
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
          type="primary"
          plain
          icon="el-icon-plus"
          size="mini"
          @click="handleAdd"
          v-hasPermi="['education:order:add']"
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
          v-hasPermi="['education:order:edit']"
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
          v-hasPermi="['education:order:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['education:order:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="orderList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="45" align="center" />
      <el-table-column label="订单ID" align="center" prop="id" width="54" />
      <el-table-column label="订单标题" align="center" prop="title" />
      <el-table-column label="会员姓名" align="center" prop="realName" />
      <el-table-column label="专业课程" align="center" prop="subjectTitle" />
      <el-table-column label="兑换码" align="center" prop="exchangeCode" />
      <el-table-column label="订单总价格" align="center" prop="totalPrice" />
      <el-table-column label="最终支付价格" align="center" prop="payPrice" />
      <el-table-column label="订单备注" align="center" prop="remark" />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['education:order:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['education:order:remove']"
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

    <!-- 添加或修改订单对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="800px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="120px">
        <el-row>
          <el-col :span="12">
            <el-form-item label="会员" prop="memberId">
              <el-select v-model="form.memberId" placeholder="请选择会员" :disabled="form.hasMember">
                <el-option
                  v-for="dict in edu_member"
                  :key="dict.id"
                  :label="dict.real_name"
                  :value="dict.id"
                />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="课程" prop="subjectId">
              <el-select v-model="form.subjectId" placeholder="请选择课程" @change="changeSubject" :disabled="form.hasMember" >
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
          </el-col>
        </el-row>
        <template v-if="form.subjectId">
        <el-divider content-position="center">商品信息</el-divider>
        <el-row :gutter="10" class="mb8" v-if="! form.hasMember">
          <el-col :span="1.5">
            <el-button type="primary" icon="el-icon-plus" size="mini" @click="handleAddEduOrderItem">添加</el-button>
          </el-col>
          <el-col :span="1.5">
            <el-button type="danger" icon="el-icon-delete" size="mini" @click="handleDeleteEduOrderItem">删除</el-button>
          </el-col>
        </el-row>
        <el-table :data="eduOrderItemList" :row-class-name="rowEduOrderItemIndex" @selection-change="handleEduOrderItemSelectionChange" ref="eduOrderItem" style="margin-bottom:  10px">
          <el-table-column type="selection" width="55" align="center" />
          <el-table-column label="商品" prop="productId" >
            <template slot-scope="scope">
              <el-select v-model="scope.row.productId" placeholder="请输入商品" @change="(proId)=>{changeProductFun(proId, scope.$index)}" :disabled="form.hasMember">
                <el-option
                  v-for="dict in edu_product_list"
                  :key="dict.id"
                  :label="dict.title"
                  :value="dict.id"
                />
              </el-select>
            </template>
          </el-table-column>
          <el-table-column label="单价" prop="price" width="150" />
          <el-table-column label="数量" prop="num" width="150" :disabled="form.hasMember">
            <template slot-scope="scope">
              <el-input-number v-model="scope.row.num" placeholder="请输入数量" @change="countTotalPrice" style="width: 140px" :disabled="form.hasMember" />
            </template>
          </el-table-column>
          <el-table-column label="有效时长" prop="limitDays" width="150" />
        </el-table>
        </template>
        <el-row>
          <el-col :span="12">
            <el-form-item label="订单总价格" prop="totalPrice">
              <el-input v-model="form.totalPrice" placeholder="请输入订单总价格" :disabled="form.hasMember" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="最终支付价格" prop="payPrice">
              <el-input v-model="form.payPrice" placeholder="请输入最终支付价格" :disabled="form.hasMember" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="12">
            <el-form-item label="兑换码" prop="exchangeCode">
              <el-input v-model="form.exchangeCode" placeholder="请输入兑换码" :disabled="form.hasMember" >
                <el-button slot="append" icon="el-icon-refresh" @click="()=>{
                  this.form.exchangeCode = this.createCode();
                }"></el-button>
              </el-input>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="订单备注" prop="remark">
              <el-input v-model="form.remark" type="textarea" placeholder="请输入内容" :disabled="form.hasMember" />
            </el-form-item>
          </el-col>
        </el-row>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button v-if="! form.hasMember" type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>
  </div>
</template>
                <script>
import { listOrder, getOrder, delOrder, addOrder, updateOrder, getOrderedu_member, getOrderedu_subject_mojor, getProductBySubId  } from "@/api/education/order";

export default {
  name: "Order",
  dicts: ['edu_product_type'],
  data() {
    return {
      // 遮罩层
      loading: true,
      // 选中数组
      ids: [],
      // 子表选中数据
      checkedEduOrderItem: [],
      // 非单个禁用
      single: true,
      // 非多个禁用
      multiple: true,
      // 显示搜索条件
      showSearch: true,
      // 总条数
      total: 0,
      // 订单表格数据
      orderList: [],
      // 商品表格数据
      eduOrderItemList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      edu_member: [], // 会员
      edu_subject_mojor: [], // 课程
      edu_product_list:[], // 商品列表
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        memberId: null,
        subjectId: null,
        exchangeCode: null,
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        subjectId: [
          { required: true, message: "课程不能为空", trigger: "blur" }
        ],
        exchangeCode: [
          { required: true, message: "兑换码不能为空", trigger: "blur" }
        ],
        totalPrice: [
          { required: true, message: "订单总价格不能为空", trigger: "blur" }
        ],
        payPrice: [
          { required: true, message: "最终支付价格不能为空", trigger: "blur" }
        ],
        createTime: [
          { required: true, message: "创建时间不能为空", trigger: "blur" }
        ],
        updateTime: [
          { required: true, message: "更新时间不能为空", trigger: "blur" }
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
    createCode() {
      let str = "qwertyuiopasdfghjklzxcvbnm" + "QWERTYUIOPASDFGHJKLZXCVBNM" + "0123456789";
      let code = "";
      let arr = [];
      for (let i = 0; i < str.length; i++) {
        arr.push(str[i]);
      }
      for (let i = 0; i < 12; i++) {
        let index = Math.floor((Math.random() * arr.length));
        if (code.indexOf(arr[index]) == -1) {
          code += arr[index];
        } else {
          i--;
        }
      }
      return code;
    },
    countTotalPrice() {
      // 计算订单总金额
      let tPrice = 0;
      this.eduOrderItemList.forEach(item=>{
        tPrice += item.price * item.num;
      });
      this.form.totalPrice = tPrice;
      this.form.payPrice = tPrice;
    },
    changeProductFun(proId, rowIndex) {
      let proObj = this.edu_product_list.filter(ii=>ii.id == proId)[0];
      // eduOrderItemList
      this.eduOrderItemList[rowIndex].price = proObj.price;
      this.eduOrderItemList[rowIndex].num = 1;
      this.eduOrderItemList[rowIndex].limitDays = proObj.limited_days;
      this.eduOrderItemList[rowIndex].productType = proObj.type;
      this.eduOrderItemList[rowIndex].typeVal = proObj.type_val;

      this.countTotalPrice();

    },
    changeSubject(subId){
      this.getProductBySubIdFun(subId);
    },
    getProductBySubIdFun(subId) {
      getProductBySubId(subId).then(res =>{
        this.edu_product_list = res.data;
      });
    },
    /** 查询订单列表 */
    getList() {
      this.loading = true;
      listOrder(this.queryParams).then(response => {
        this.orderList = response.rows;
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
        exchangeCode: null,
        totalPrice: null,
        payPrice: null,
        remark: null,
        createBy: null,
        createTime: null,
        updateBy: null,
        updateTime: null,
        delFlag: null
      };
      this.eduOrderItemList = [];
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
      this.title = "添加订单";
      this.form.exchangeCode = this.createCode();
      this.form.hasMember = false;
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const id = row.id || this.ids
      getOrder(id).then(response => {
        this.form = response.data;
        this.form.hasMember = this.form.memberId;
        this.getProductBySubIdFun(this.form.subjectId);
        this.eduOrderItemList = response.data.eduOrderItemList;
        this.open = true;
        this.title = "修改订单";
      });
    },
    getedu_memberList() {
      getOrderedu_member().then(response => {
        this.edu_member = response.data;
      });
    },
    getedu_subject_mojorList() {
      getOrderedu_subject_mojor().then(response => {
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
          this.form.eduOrderItemList = this.eduOrderItemList;
          if (this.form.id != null) {
            updateOrder(this.form).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            // title
            let tt = [];
            this.eduOrderItemList.forEach(item => {
              let pt = item.productType;
              let proId = item.productId;
              let price = item.price;
              let proTitle = this.edu_product_list.filter(ii=>ii.id == proId)[0].title;
              let typeVal = item.typeVal;
              let lDay = item.limitDays;
              let num = item.num;
              tt.push(`[类型:${pt}, ${proTitle}, 价格:${price}, 套餐:${typeVal}, 有效期:${lDay}, 数量:${num}]`)
            });
            this.form.title = tt.join('|');
            addOrder(this.form).then(response => {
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
      this.$modal.confirm('是否确认删除订单编号为"' + ids + '"的数据项？').then(function() {
        return delOrder(ids);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
	/** 商品序号 */
    rowEduOrderItemIndex({ row, rowIndex }) {
      row.index = rowIndex + 1;
    },
    /** 商品添加按钮操作 */
    handleAddEduOrderItem() {
      let obj = {};
      obj.productId = "";
      obj.productType = "";
      obj.price = "";
      obj.num = "";
      obj.limitDays = "";
      obj.remark = "";
      this.eduOrderItemList.push(obj);
    },
    /** 商品删除按钮操作 */
    handleDeleteEduOrderItem() {
      if (this.checkedEduOrderItem.length == 0) {
        this.$modal.msgError("请先选择要删除的商品数据");
      } else {
        const eduOrderItemList = this.eduOrderItemList;
        const checkedEduOrderItem = this.checkedEduOrderItem;
        this.eduOrderItemList = eduOrderItemList.filter(function(item) {
          return checkedEduOrderItem.indexOf(item.index) == -1
        });
      }
    },
    /** 复选框选中数据 */
    handleEduOrderItemSelectionChange(selection) {
      this.checkedEduOrderItem = selection.map(item => item.index)
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('education/order/export', {
        ...this.queryParams
      }, `order_${new Date().getTime()}.xlsx`)
    }
  }
};
</script>
