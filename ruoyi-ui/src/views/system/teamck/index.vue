<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="球队名称" prop="teamName">
        <el-input
          v-model="queryParams.teamName"
          placeholder="请输入球队名称"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="球队代码" prop="teamCode">
        <el-input
          v-model="queryParams.teamCode"
          placeholder="请输入球队代码"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="成立日期" prop="foundedDate">
        <el-date-picker clearable
          v-model="queryParams.foundedDate"
          type="date"
          value-format="yyyy-MM-dd"
          placeholder="请选择成立日期">
        </el-date-picker>
      </el-form-item>
      <el-form-item label="主场" prop="homeStadium">
        <el-input
          v-model="queryParams.homeStadium"
          placeholder="请输入主场"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="所在城市" prop="city">
        <el-input
          v-model="queryParams.city"
          placeholder="请输入所在城市"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="主教练" prop="coach">
        <el-input
          v-model="queryParams.coach"
          placeholder="请输入主教练"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="球队管理员ID" prop="managerId">
        <el-input
          v-model="queryParams.managerId"
          placeholder="请输入球队管理员ID"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="总比赛场次" prop="totalMatches">
        <el-input
          v-model="queryParams.totalMatches"
          placeholder="请输入总比赛场次"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="胜场" prop="wins">
        <el-input
          v-model="queryParams.wins"
          placeholder="请输入胜场"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="平场" prop="draws">
        <el-input
          v-model="queryParams.draws"
          placeholder="请输入平场"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="负场" prop="losses">
        <el-input
          v-model="queryParams.losses"
          placeholder="请输入负场"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="进球数" prop="goalsFor">
        <el-input
          v-model="queryParams.goalsFor"
          placeholder="请输入进球数"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="失球数" prop="goalsAgainst">
        <el-input
          v-model="queryParams.goalsAgainst"
          placeholder="请输入失球数"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="当前积分" prop="currentPoints">
        <el-input
          v-model="queryParams.currentPoints"
          placeholder="请输入当前积分"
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
          v-hasPermi="['system:teamck:add']"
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
          v-hasPermi="['system:teamck:edit']"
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
          v-hasPermi="['system:teamck:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['system:teamck:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="teamckList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="球队ID" align="center" prop="teamId" />
      <el-table-column label="球队名称" align="center" prop="teamName" />
      <el-table-column label="球队代码" align="center" prop="teamCode" />
      <el-table-column label="球队Logo" align="center" prop="logo" />
      <el-table-column label="成立日期" align="center" prop="foundedDate" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.foundedDate, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="主场" align="center" prop="homeStadium" />
      <el-table-column label="所在城市" align="center" prop="city" />
      <el-table-column label="主教练" align="center" prop="coach" />
      <el-table-column label="球队管理员ID" align="center" prop="managerId" />
      <el-table-column label="总比赛场次" align="center" prop="totalMatches" />
      <el-table-column label="胜场" align="center" prop="wins" />
      <el-table-column label="平场" align="center" prop="draws" />
      <el-table-column label="负场" align="center" prop="losses" />
      <el-table-column label="进球数" align="center" prop="goalsFor" />
      <el-table-column label="失球数" align="center" prop="goalsAgainst" />
      <el-table-column label="当前积分" align="center" prop="currentPoints" />
      <el-table-column label="状态" align="center" prop="status" />
      <el-table-column label="备注" align="center" prop="remark" />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['system:teamck:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['system:teamck:remove']"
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

    <!-- 添加或修改球队信息对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="500px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="80px">
        <el-form-item label="球队名称" prop="teamName">
          <el-input v-model="form.teamName" placeholder="请输入球队名称" />
        </el-form-item>
        <el-form-item label="球队代码" prop="teamCode">
          <el-input v-model="form.teamCode" placeholder="请输入球队代码" />
        </el-form-item>
        <el-form-item label="球队Logo" prop="logo">
          <el-input v-model="form.logo" type="textarea" placeholder="请输入内容" />
        </el-form-item>
        <el-form-item label="成立日期" prop="foundedDate">
          <el-date-picker clearable
            v-model="form.foundedDate"
            type="date"
            value-format="yyyy-MM-dd"
            placeholder="请选择成立日期">
          </el-date-picker>
        </el-form-item>
        <el-form-item label="主场" prop="homeStadium">
          <el-input v-model="form.homeStadium" placeholder="请输入主场" />
        </el-form-item>
        <el-form-item label="所在城市" prop="city">
          <el-input v-model="form.city" placeholder="请输入所在城市" />
        </el-form-item>
        <el-form-item label="主教练" prop="coach">
          <el-input v-model="form.coach" placeholder="请输入主教练" />
        </el-form-item>
        <el-form-item label="球队管理员ID" prop="managerId">
          <el-input v-model="form.managerId" placeholder="请输入球队管理员ID" />
        </el-form-item>
        <el-form-item label="总比赛场次" prop="totalMatches">
          <el-input v-model="form.totalMatches" placeholder="请输入总比赛场次" />
        </el-form-item>
        <el-form-item label="胜场" prop="wins">
          <el-input v-model="form.wins" placeholder="请输入胜场" />
        </el-form-item>
        <el-form-item label="平场" prop="draws">
          <el-input v-model="form.draws" placeholder="请输入平场" />
        </el-form-item>
        <el-form-item label="负场" prop="losses">
          <el-input v-model="form.losses" placeholder="请输入负场" />
        </el-form-item>
        <el-form-item label="进球数" prop="goalsFor">
          <el-input v-model="form.goalsFor" placeholder="请输入进球数" />
        </el-form-item>
        <el-form-item label="失球数" prop="goalsAgainst">
          <el-input v-model="form.goalsAgainst" placeholder="请输入失球数" />
        </el-form-item>
        <el-form-item label="当前积分" prop="currentPoints">
          <el-input v-model="form.currentPoints" placeholder="请输入当前积分" />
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
import { listTeamck, getTeamck, delTeamck, addTeamck, updateTeamck } from "@/api/system/teamck"

export default {
  name: "Teamck",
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
      // 球队信息表格数据
      teamckList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        teamName: null,
        teamCode: null,
        logo: null,
        foundedDate: null,
        homeStadium: null,
        city: null,
        coach: null,
        managerId: null,
        totalMatches: null,
        wins: null,
        draws: null,
        losses: null,
        goalsFor: null,
        goalsAgainst: null,
        currentPoints: null,
        status: null,
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        teamName: [
          { required: true, message: "球队名称不能为空", trigger: "blur" }
        ],
        teamCode: [
          { required: true, message: "球队代码不能为空", trigger: "blur" }
        ],
      }
    }
  },
  created() {
    this.getList()
  },
  methods: {
    /** 查询球队信息列表 */
    getList() {
      this.loading = true
      listTeamck(this.queryParams).then(response => {
        this.teamckList = response.rows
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
        teamId: null,
        teamName: null,
        teamCode: null,
        logo: null,
        foundedDate: null,
        homeStadium: null,
        city: null,
        coach: null,
        managerId: null,
        totalMatches: null,
        wins: null,
        draws: null,
        losses: null,
        goalsFor: null,
        goalsAgainst: null,
        currentPoints: null,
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
      this.ids = selection.map(item => item.teamId)
      this.single = selection.length!==1
      this.multiple = !selection.length
    },
    /** 新增按钮操作 */
    handleAdd() {
      this.reset()
      this.open = true
      this.title = "添加球队信息"
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset()
      const teamId = row.teamId || this.ids
      getTeamck(teamId).then(response => {
        this.form = response.data
        this.open = true
        this.title = "修改球队信息"
      })
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.teamId != null) {
            updateTeamck(this.form).then(response => {
              this.$modal.msgSuccess("修改成功")
              this.open = false
              this.getList()
            })
          } else {
            addTeamck(this.form).then(response => {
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
      const teamIds = row.teamId || this.ids
      this.$modal.confirm('是否确认删除球队信息编号为"' + teamIds + '"的数据项？').then(function() {
        return delTeamck(teamIds)
      }).then(() => {
        this.getList()
        this.$modal.msgSuccess("删除成功")
      }).catch(() => {})
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('system/teamck/export', {
        ...this.queryParams
      }, `teamck_${new Date().getTime()}.xlsx`)
    }
  }
}
</script>
