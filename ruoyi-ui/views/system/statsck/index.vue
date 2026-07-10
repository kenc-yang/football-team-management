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
      <el-form-item label="用户ID" prop="userId">
        <el-input
          v-model="queryParams.userId"
          placeholder="请输入用户ID"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="用户账号" prop="userName">
        <el-input
          v-model="queryParams.userName"
          placeholder="请输入用户账号"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="用户昵称" prop="nickName">
        <el-input
          v-model="queryParams.nickName"
          placeholder="请输入用户昵称"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="手机号码" prop="phonenumber">
        <el-input
          v-model="queryParams.phonenumber"
          placeholder="请输入手机号码"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="用户邮箱" prop="email">
        <el-input
          v-model="queryParams.email"
          placeholder="请输入用户邮箱"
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
      <el-form-item label="身高(cm)" prop="height">
        <el-input
          v-model="queryParams.height"
          placeholder="请输入身高(cm)"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="体重(kg)" prop="weight">
        <el-input
          v-model="queryParams.weight"
          placeholder="请输入体重(kg)"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="国籍" prop="nationality">
        <el-input
          v-model="queryParams.nationality"
          placeholder="请输入国籍"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="惯用脚" prop="preferredFoot">
        <el-input
          v-model="queryParams.preferredFoot"
          placeholder="请输入惯用脚"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="总进球数" prop="totalGoals">
        <el-input
          v-model="queryParams.totalGoals"
          placeholder="请输入总进球数"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="总助攻数" prop="totalAssists">
        <el-input
          v-model="queryParams.totalAssists"
          placeholder="请输入总助攻数"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="总黄牌数" prop="totalYellowCards">
        <el-input
          v-model="queryParams.totalYellowCards"
          placeholder="请输入总黄牌数"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="总红牌数" prop="totalRedCards">
        <el-input
          v-model="queryParams.totalRedCards"
          placeholder="请输入总红牌数"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="总出场时间(分钟)" prop="totalPlayingTime">
        <el-input
          v-model="queryParams.totalPlayingTime"
          placeholder="请输入总出场时间(分钟)"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="平均评分" prop="avgRating">
        <el-input
          v-model="queryParams.avgRating"
          placeholder="请输入平均评分"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="${comment}" prop="totalMatches">
        <el-input
          v-model="queryParams.totalMatches"
          placeholder="请输入${comment}"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="${comment}" prop="startingMatches">
        <el-input
          v-model="queryParams.startingMatches"
          placeholder="请输入${comment}"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="${comment}" prop="avgMatchRating">
        <el-input
          v-model="queryParams.avgMatchRating"
          placeholder="请输入${comment}"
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
          v-hasPermi="['system:statsck:add']"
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
          v-hasPermi="['system:statsck:edit']"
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
          v-hasPermi="['system:statsck:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['system:statsck:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="statsckList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="球员ID" align="center" prop="playerId" />
      <el-table-column label="用户ID" align="center" prop="userId" />
      <el-table-column label="用户账号" align="center" prop="userName" />
      <el-table-column label="用户昵称" align="center" prop="nickName" />
      <el-table-column label="手机号码" align="center" prop="phonenumber" />
      <el-table-column label="用户邮箱" align="center" prop="email" />
      <el-table-column label="用户性别" align="center" prop="sex" />
      <el-table-column label="球队名称" align="center" prop="teamName" />
      <el-table-column label="身高(cm)" align="center" prop="height" />
      <el-table-column label="体重(kg)" align="center" prop="weight" />
      <el-table-column label="国籍" align="center" prop="nationality" />
      <el-table-column label="惯用脚" align="center" prop="preferredFoot" />
      <el-table-column label="总进球数" align="center" prop="totalGoals" />
      <el-table-column label="总助攻数" align="center" prop="totalAssists" />
      <el-table-column label="总黄牌数" align="center" prop="totalYellowCards" />
      <el-table-column label="总红牌数" align="center" prop="totalRedCards" />
      <el-table-column label="总出场时间(分钟)" align="center" prop="totalPlayingTime" />
      <el-table-column label="平均评分" align="center" prop="avgRating" />
      <el-table-column label="照片URL" align="center" prop="photoUrl" />
      <el-table-column label="状态" align="center" prop="playingStatus" />
      <el-table-column label="${comment}" align="center" prop="totalMatches" />
      <el-table-column label="${comment}" align="center" prop="startingMatches" />
      <el-table-column label="${comment}" align="center" prop="avgMatchRating" />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['system:statsck:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['system:statsck:remove']"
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
        <el-form-item label="球员ID" prop="playerId">
          <el-input v-model="form.playerId" placeholder="请输入球员ID" />
        </el-form-item>
        <el-form-item label="用户ID" prop="userId">
          <el-input v-model="form.userId" placeholder="请输入用户ID" />
        </el-form-item>
        <el-form-item label="用户账号" prop="userName">
          <el-input v-model="form.userName" placeholder="请输入用户账号" />
        </el-form-item>
        <el-form-item label="用户昵称" prop="nickName">
          <el-input v-model="form.nickName" placeholder="请输入用户昵称" />
        </el-form-item>
        <el-form-item label="手机号码" prop="phonenumber">
          <el-input v-model="form.phonenumber" placeholder="请输入手机号码" />
        </el-form-item>
        <el-form-item label="用户邮箱" prop="email">
          <el-input v-model="form.email" placeholder="请输入用户邮箱" />
        </el-form-item>
        <el-form-item label="球队名称" prop="teamName">
          <el-input v-model="form.teamName" placeholder="请输入球队名称" />
        </el-form-item>
        <el-form-item label="身高(cm)" prop="height">
          <el-input v-model="form.height" placeholder="请输入身高(cm)" />
        </el-form-item>
        <el-form-item label="体重(kg)" prop="weight">
          <el-input v-model="form.weight" placeholder="请输入体重(kg)" />
        </el-form-item>
        <el-form-item label="国籍" prop="nationality">
          <el-input v-model="form.nationality" placeholder="请输入国籍" />
        </el-form-item>
        <el-form-item label="惯用脚" prop="preferredFoot">
          <el-input v-model="form.preferredFoot" placeholder="请输入惯用脚" />
        </el-form-item>
        <el-form-item label="总进球数" prop="totalGoals">
          <el-input v-model="form.totalGoals" placeholder="请输入总进球数" />
        </el-form-item>
        <el-form-item label="总助攻数" prop="totalAssists">
          <el-input v-model="form.totalAssists" placeholder="请输入总助攻数" />
        </el-form-item>
        <el-form-item label="总黄牌数" prop="totalYellowCards">
          <el-input v-model="form.totalYellowCards" placeholder="请输入总黄牌数" />
        </el-form-item>
        <el-form-item label="总红牌数" prop="totalRedCards">
          <el-input v-model="form.totalRedCards" placeholder="请输入总红牌数" />
        </el-form-item>
        <el-form-item label="总出场时间(分钟)" prop="totalPlayingTime">
          <el-input v-model="form.totalPlayingTime" placeholder="请输入总出场时间(分钟)" />
        </el-form-item>
        <el-form-item label="平均评分" prop="avgRating">
          <el-input v-model="form.avgRating" placeholder="请输入平均评分" />
        </el-form-item>
        <el-form-item label="照片URL" prop="photoUrl">
          <el-input v-model="form.photoUrl" type="textarea" placeholder="请输入内容" />
        </el-form-item>
        <el-form-item label="${comment}" prop="totalMatches">
          <el-input v-model="form.totalMatches" placeholder="请输入${comment}" />
        </el-form-item>
        <el-form-item label="${comment}" prop="startingMatches">
          <el-input v-model="form.startingMatches" placeholder="请输入${comment}" />
        </el-form-item>
        <el-form-item label="${comment}" prop="avgMatchRating">
          <el-input v-model="form.avgMatchRating" placeholder="请输入${comment}" />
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
import { listStatsck, getStatsck, delStatsck, addStatsck, updateStatsck } from "@/api/system/statsck"

export default {
  name: "Statsck",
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
      statsckList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        playerId: null,
        userId: null,
        userName: null,
        nickName: null,
        phonenumber: null,
        email: null,
        sex: null,
        teamName: null,
        height: null,
        weight: null,
        nationality: null,
        preferredFoot: null,
        totalGoals: null,
        totalAssists: null,
        totalYellowCards: null,
        totalRedCards: null,
        totalPlayingTime: null,
        avgRating: null,
        photoUrl: null,
        playingStatus: null,
        totalMatches: null,
        startingMatches: null,
        avgMatchRating: null
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        playerId: [
          { required: true, message: "球员ID不能为空", trigger: "blur" }
        ],
        userId: [
          { required: true, message: "用户ID不能为空", trigger: "blur" }
        ],
        userName: [
          { required: true, message: "用户账号不能为空", trigger: "blur" }
        ],
        nickName: [
          { required: true, message: "用户昵称不能为空", trigger: "blur" }
        ],
        totalMatches: [
          { required: true, message: "$comment不能为空", trigger: "blur" }
        ],
        avgMatchRating: [
          { required: true, message: "$comment不能为空", trigger: "blur" }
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
      listStatsck(this.queryParams).then(response => {
        this.statsckList = response.rows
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
        playerId: null,
        userId: null,
        userName: null,
        nickName: null,
        phonenumber: null,
        email: null,
        sex: null,
        teamName: null,
        height: null,
        weight: null,
        nationality: null,
        preferredFoot: null,
        totalGoals: null,
        totalAssists: null,
        totalYellowCards: null,
        totalRedCards: null,
        totalPlayingTime: null,
        avgRating: null,
        photoUrl: null,
        playingStatus: null,
        totalMatches: null,
        startingMatches: null,
        avgMatchRating: null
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
      this.ids = selection.map(item => item.playerId)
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
      const playerId = row.playerId || this.ids
      getStatsck(playerId).then(response => {
        this.form = response.data
        this.open = true
        this.title = "修改VIEW"
      })
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.playerId != null) {
            updateStatsck(this.form).then(response => {
              this.$modal.msgSuccess("修改成功")
              this.open = false
              this.getList()
            })
          } else {
            addStatsck(this.form).then(response => {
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
      const playerIds = row.playerId || this.ids
      this.$modal.confirm('是否确认删除VIEW编号为"' + playerIds + '"的数据项？').then(function() {
        return delStatsck(playerIds)
      }).then(() => {
        this.getList()
        this.$modal.msgSuccess("删除成功")
      }).catch(() => {})
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('system/statsck/export', {
        ...this.queryParams
      }, `statsck_${new Date().getTime()}.xlsx`)
    }
  }
}
</script>
