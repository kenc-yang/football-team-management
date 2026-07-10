<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="球员ID" prop="playerId">
        <el-input
          v-model="queryParams.playerId"
          placeholder="请输入球员ID"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="原球队ID" prop="fromTeamId">
        <el-input
          v-model="queryParams.fromTeamId"
          placeholder="请输入原球队ID"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="新球队ID" prop="toTeamId">
        <el-input
          v-model="queryParams.toTeamId"
          placeholder="请输入新球队ID"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="转会日期" prop="transferDate">
        <el-date-picker clearable
          v-model="queryParams.transferDate"
          type="date"
          value-format="yyyy-MM-dd"
          placeholder="请选择转会日期">
        </el-date-picker>
      </el-form-item>
      <el-form-item label="转会费" prop="transferFee">
        <el-input
          v-model="queryParams.transferFee"
          placeholder="请输入转会费"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="合同年限" prop="contractYears">
        <el-input
          v-model="queryParams.contractYears"
          placeholder="请输入合同年限"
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
          v-hasPermi="['system:recordck:add']"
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
          v-hasPermi="['system:recordck:edit']"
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
          v-hasPermi="['system:recordck:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['system:recordck:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="recordckList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="转会ID" align="center" prop="transferId" />
      <el-table-column label="球员ID" align="center" prop="playerId" />
      <el-table-column label="原球队ID" align="center" prop="fromTeamId" />
      <el-table-column label="新球队ID" align="center" prop="toTeamId" />
      <el-table-column label="转会日期" align="center" prop="transferDate" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.transferDate, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="转会费" align="center" prop="transferFee" />
      <el-table-column label="合同年限" align="center" prop="contractYears" />
      <el-table-column label="转会类型" align="center" prop="transferType" />
      <el-table-column label="状态" align="center" prop="status" />
      <el-table-column label="备注" align="center" prop="remark" />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['system:recordck:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['system:recordck:remove']"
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

    <!-- 添加或修改转会记录对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="500px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="80px">
        <el-form-item label="球员ID" prop="playerId">
          <el-input v-model="form.playerId" placeholder="请输入球员ID" />
        </el-form-item>
        <el-form-item label="原球队ID" prop="fromTeamId">
          <el-input v-model="form.fromTeamId" placeholder="请输入原球队ID" />
        </el-form-item>
        <el-form-item label="新球队ID" prop="toTeamId">
          <el-input v-model="form.toTeamId" placeholder="请输入新球队ID" />
        </el-form-item>
        <el-form-item label="转会日期" prop="transferDate">
          <el-date-picker clearable
            v-model="form.transferDate"
            type="date"
            value-format="yyyy-MM-dd"
            placeholder="请选择转会日期">
          </el-date-picker>
        </el-form-item>
        <el-form-item label="转会费" prop="transferFee">
          <el-input v-model="form.transferFee" placeholder="请输入转会费" />
        </el-form-item>
        <el-form-item label="合同年限" prop="contractYears">
          <el-input v-model="form.contractYears" placeholder="请输入合同年限" />
        </el-form-item>
        <el-form-item label="备注" prop="remark">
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
import { listRecordck, getRecordck, delRecordck, addRecordck, updateRecordck } from "@/api/system/recordck"

export default {
  name: "Recordck",
  data() {
    return {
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
      // 转会记录表格数据
      recordckList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        playerId: null,
        fromTeamId: null,
        toTeamId: null,
        transferDate: null,
        transferFee: null,
        contractYears: null,
        transferType: null,
        status: null,
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        playerId: [
          { required: true, message: "球员ID不能为空", trigger: "blur" }
        ],
        toTeamId: [
          { required: true, message: "新球队ID不能为空", trigger: "blur" }
        ],
        transferDate: [
          { required: true, message: "转会日期不能为空", trigger: "blur" }
        ],
      }
    }
  },
  created() {
    this.getList()
  },
  methods: {
    /** 查询转会记录列表 */
    getList() {
      this.loading = true
      listRecordck(this.queryParams).then(response => {
        this.recordckList = response.rows
        this.total = response.total
        this.loading = false
      })
    },
    // 取消按钮
    cancel() {
      this.open = false
      this.reset()
    },
    // 表单重置
    reset() {
      this.form = {
        transferId: null,
        playerId: null,
        fromTeamId: null,
        toTeamId: null,
        transferDate: null,
        transferFee: null,
        contractYears: null,
        transferType: null,
        status: null,
        createBy: null,
        createTime: null,
        updateBy: null,
        updateTime: null,
        remark: null
      }
      this.resetForm("form")
    },
    /** 搜索按钮操作 */
    handleQuery() {
      this.queryParams.pageNum = 1
      this.getList()
    },
    /** 重置按钮操作 */
    resetQuery() {
      this.resetForm("queryForm")
      this.handleQuery()
    },
    // 多选框选中数据
    handleSelectionChange(selection) {
      this.ids = selection.map(item => item.transferId)
      this.single = selection.length!==1
      this.multiple = !selection.length
    },
    /** 新增按钮操作 */
    handleAdd() {
      this.reset()
      this.open = true
      this.title = "添加转会记录"
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset()
      const transferId = row.transferId || this.ids
      getRecordck(transferId).then(response => {
        this.form = response.data
        this.open = true
        this.title = "修改转会记录"
      })
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.transferId != null) {
            updateRecordck(this.form).then(response => {
              this.$modal.msgSuccess("修改成功")
              this.open = false
              this.getList()
            })
          } else {
            addRecordck(this.form).then(response => {
              this.$modal.msgSuccess("新增成功")
              this.open = false
              this.getList()
            })
          }
        }
      })
    },
    /** 删除按钮操作 */
    handleDelete(row) {
      const transferIds = row.transferId || this.ids
      this.$modal.confirm('是否确认删除转会记录编号为"' + transferIds + '"的数据项？').then(function() {
        return delRecordck(transferIds)
      }).then(() => {
        this.getList()
        this.$modal.msgSuccess("删除成功")
      }).catch(() => {})
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('system/recordck/export', {
        ...this.queryParams
      }, `recordck_${new Date().getTime()}.xlsx`)
    }
  }
}
</script>
