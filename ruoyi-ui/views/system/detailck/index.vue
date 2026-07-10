<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="留言ID" prop="messageId">
        <el-input
          v-model="queryParams.messageId"
          placeholder="请输入留言ID"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="球迷用户ID" prop="fanId">
        <el-input
          v-model="queryParams.fanId"
          placeholder="请输入球迷用户ID"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="用户昵称" prop="fanName">
        <el-input
          v-model="queryParams.fanName"
          placeholder="请输入用户昵称"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="球员ID" prop="playerId">
        <el-input
          v-model="queryParams.playerId"
          placeholder="请输入球员ID"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="用户昵称" prop="playerName">
        <el-input
          v-model="queryParams.playerName"
          placeholder="请输入用户昵称"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="球队名称" prop="teamName">
        <el-input
          v-model="queryParams.teamName"
          placeholder="请输入球队名称"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="留言时间" prop="messageTime">
        <el-date-picker clearable
          v-model="queryParams.messageTime"
          type="date"
          value-format="yyyy-MM-dd"
          placeholder="请选择留言时间">
        </el-date-picker>
      </el-form-item>
      <el-form-item label="回复时间" prop="replyTime">
        <el-date-picker clearable
          v-model="queryParams.replyTime"
          type="date"
          value-format="yyyy-MM-dd"
          placeholder="请选择回复时间">
        </el-date-picker>
      </el-form-item>
      <el-form-item label="是否公开" prop="isPublic">
        <el-input
          v-model="queryParams.isPublic"
          placeholder="请输入是否公开"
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
          v-hasPermi="['system:detailck:add']"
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
          v-hasPermi="['system:detailck:edit']"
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
          v-hasPermi="['system:detailck:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['system:detailck:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="detailckList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="留言ID" align="center" prop="messageId" />
      <el-table-column label="球迷用户ID" align="center" prop="fanId" />
      <el-table-column label="用户昵称" align="center" prop="fanName" />
      <el-table-column label="球员ID" align="center" prop="playerId" />
      <el-table-column label="用户昵称" align="center" prop="playerName" />
      <el-table-column label="球队名称" align="center" prop="teamName" />
      <el-table-column label="留言内容" align="center" prop="messageContent" />
      <el-table-column label="留言时间" align="center" prop="messageTime" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.messageTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="回复内容" align="center" prop="replyContent" />
      <el-table-column label="回复时间" align="center" prop="replyTime" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.replyTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="状态" align="center" prop="status" />
      <el-table-column label="是否公开" align="center" prop="isPublic" />
      <el-table-column label="${comment}" align="center" prop="replyStatus" />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['system:detailck:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['system:detailck:remove']"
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

    <!-- 添加或修改VIEW对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="500px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="80px">
        <el-form-item label="留言ID" prop="messageId">
          <el-input v-model="form.messageId" placeholder="请输入留言ID" />
        </el-form-item>
        <el-form-item label="球迷用户ID" prop="fanId">
          <el-input v-model="form.fanId" placeholder="请输入球迷用户ID" />
        </el-form-item>
        <el-form-item label="用户昵称" prop="fanName">
          <el-input v-model="form.fanName" placeholder="请输入用户昵称" />
        </el-form-item>
        <el-form-item label="球员ID" prop="playerId">
          <el-input v-model="form.playerId" placeholder="请输入球员ID" />
        </el-form-item>
        <el-form-item label="用户昵称" prop="playerName">
          <el-input v-model="form.playerName" placeholder="请输入用户昵称" />
        </el-form-item>
        <el-form-item label="球队名称" prop="teamName">
          <el-input v-model="form.teamName" placeholder="请输入球队名称" />
        </el-form-item>
        <el-form-item label="留言内容">
          <editor v-model="form.messageContent" :min-height="192"/>
        </el-form-item>
        <el-form-item label="留言时间" prop="messageTime">
          <el-date-picker clearable
            v-model="form.messageTime"
            type="date"
            value-format="yyyy-MM-dd"
            placeholder="请选择留言时间">
          </el-date-picker>
        </el-form-item>
        <el-form-item label="回复内容">
          <editor v-model="form.replyContent" :min-height="192"/>
        </el-form-item>
        <el-form-item label="回复时间" prop="replyTime">
          <el-date-picker clearable
            v-model="form.replyTime"
            type="date"
            value-format="yyyy-MM-dd"
            placeholder="请选择回复时间">
          </el-date-picker>
        </el-form-item>
        <el-form-item label="是否公开" prop="isPublic">
          <el-input v-model="form.isPublic" placeholder="请输入是否公开" />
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
import { listDetailck, getDetailck, delDetailck, addDetailck, updateDetailck } from "@/api/system/detailck"

export default {
  name: "Detailck",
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
      // VIEW表格数据
      detailckList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        messageId: null,
        fanId: null,
        fanName: null,
        playerId: null,
        playerName: null,
        teamName: null,
        messageContent: null,
        messageTime: null,
        replyContent: null,
        replyTime: null,
        status: null,
        isPublic: null,
        replyStatus: null
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        messageId: [
          { required: true, message: "留言ID不能为空", trigger: "blur" }
        ],
        fanId: [
          { required: true, message: "球迷用户ID不能为空", trigger: "blur" }
        ],
        fanName: [
          { required: true, message: "用户昵称不能为空", trigger: "blur" }
        ],
        playerId: [
          { required: true, message: "球员ID不能为空", trigger: "blur" }
        ],
        playerName: [
          { required: true, message: "用户昵称不能为空", trigger: "blur" }
        ],
        messageContent: [
          { required: true, message: "留言内容不能为空", trigger: "blur" }
        ],
        messageTime: [
          { required: true, message: "留言时间不能为空", trigger: "blur" }
        ],
        replyStatus: [
          { required: true, message: "$comment不能为空", trigger: "change" }
        ]
      }
    }
  },
  created() {
    this.getList()
  },
  methods: {
    /** 查询VIEW列表 */
    getList() {
      this.loading = true
      listDetailck(this.queryParams).then(response => {
        this.detailckList = response.rows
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
        messageId: null,
        fanId: null,
        fanName: null,
        playerId: null,
        playerName: null,
        teamName: null,
        messageContent: null,
        messageTime: null,
        replyContent: null,
        replyTime: null,
        status: null,
        isPublic: null,
        replyStatus: null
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
      this.ids = selection.map(item => item.messageId)
      this.single = selection.length!==1
      this.multiple = !selection.length
    },
    /** 新增按钮操作 */
    handleAdd() {
      this.reset()
      this.open = true
      this.title = "添加VIEW"
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset()
      const messageId = row.messageId || this.ids
      getDetailck(messageId).then(response => {
        this.form = response.data
        this.open = true
        this.title = "修改VIEW"
      })
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.messageId != null) {
            updateDetailck(this.form).then(response => {
              this.$modal.msgSuccess("修改成功")
              this.open = false
              this.getList()
            })
          } else {
            addDetailck(this.form).then(response => {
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
      const messageIds = row.messageId || this.ids
      this.$modal.confirm('是否确认删除VIEW编号为"' + messageIds + '"的数据项？').then(function() {
        return delDetailck(messageIds)
      }).then(() => {
        this.getList()
        this.$modal.msgSuccess("删除成功")
      }).catch(() => {})
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('system/detailck/export', {
        ...this.queryParams
      }, `detailck_${new Date().getTime()}.xlsx`)
    }
  }
}
</script>
