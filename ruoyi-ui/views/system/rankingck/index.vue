<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="球队ID" prop="teamId">
        <el-input
          v-model="queryParams.teamId"
          placeholder="请输入球队ID"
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
      <el-form-item label="当前积分" prop="currentPoints">
        <el-input
          v-model="queryParams.currentPoints"
          placeholder="请输入当前积分"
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
      <el-form-item label="${comment}" prop="goalDifference">
        <el-input
          v-model="queryParams.goalDifference"
          placeholder="请输入${comment}"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="${comment}" prop="winPercentage">
        <el-input
          v-model="queryParams.winPercentage"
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
          v-hasPermi="['system:rankingck:add']"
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
          v-hasPermi="['system:rankingck:edit']"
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
          v-hasPermi="['system:rankingck:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['system:rankingck:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="rankingckList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="球队ID" align="center" prop="teamId" />
      <el-table-column label="球队名称" align="center" prop="teamName" />
      <el-table-column label="球队Logo" align="center" prop="logo" />
      <el-table-column label="当前积分" align="center" prop="currentPoints" />
      <el-table-column label="总比赛场次" align="center" prop="totalMatches" />
      <el-table-column label="胜场" align="center" prop="wins" />
      <el-table-column label="平场" align="center" prop="draws" />
      <el-table-column label="负场" align="center" prop="losses" />
      <el-table-column label="进球数" align="center" prop="goalsFor" />
      <el-table-column label="失球数" align="center" prop="goalsAgainst" />
      <el-table-column label="${comment}" align="center" prop="goalDifference" />
      <el-table-column label="${comment}" align="center" prop="winPercentage" />
      <el-table-column label="${comment}" align="center" prop="rankPosition" />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['system:rankingck:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['system:rankingck:remove']"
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
        <el-form-item label="球队ID" prop="teamId">
          <el-input v-model="form.teamId" placeholder="请输入球队ID" />
        </el-form-item>
        <el-form-item label="球队名称" prop="teamName">
          <el-input v-model="form.teamName" placeholder="请输入球队名称" />
        </el-form-item>
        <el-form-item label="球队Logo" prop="logo">
          <el-input v-model="form.logo" type="textarea" placeholder="请输入内容" />
        </el-form-item>
        <el-form-item label="当前积分" prop="currentPoints">
          <el-input v-model="form.currentPoints" placeholder="请输入当前积分" />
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
        <el-form-item label="${comment}" prop="goalDifference">
          <el-input v-model="form.goalDifference" placeholder="请输入${comment}" />
        </el-form-item>
        <el-form-item label="${comment}" prop="winPercentage">
          <el-input v-model="form.winPercentage" placeholder="请输入${comment}" />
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
import { listRankingck, getRankingck, delRankingck, addRankingck, updateRankingck } from "@/api/system/rankingck"

export default {
  name: "Rankingck",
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
      rankingckList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        teamId: null,
        teamName: null,
        logo: null,
        currentPoints: null,
        totalMatches: null,
        wins: null,
        draws: null,
        losses: null,
        goalsFor: null,
        goalsAgainst: null,
        goalDifference: null,
        winPercentage: null,
        rankPosition: null
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        teamId: [
          { required: true, message: "球队ID不能为空", trigger: "blur" }
        ],
        teamName: [
          { required: true, message: "球队名称不能为空", trigger: "blur" }
        ],
        rankPosition: [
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
      listRankingck(this.queryParams).then(response => {
        this.rankingckList = response.rows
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
        logo: null,
        currentPoints: null,
        totalMatches: null,
        wins: null,
        draws: null,
        losses: null,
        goalsFor: null,
        goalsAgainst: null,
        goalDifference: null,
        winPercentage: null,
        rankPosition: null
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
      this.title = "添加VIEW"
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset()
      const teamId = row.teamId || this.ids
      getRankingck(teamId).then(response => {
        this.form = response.data
        this.open = true
        this.title = "修改VIEW"
      })
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.teamId != null) {
            updateRankingck(this.form).then(response => {
              this.$modal.msgSuccess("修改成功")
              this.open = false
              this.getList()
            })
          } else {
            addRankingck(this.form).then(response => {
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
      this.$modal.confirm('是否确认删除VIEW编号为"' + teamIds + '"的数据项？').then(function() {
        return delRankingck(teamIds)
      }).then(() => {
        this.getList()
        this.$modal.msgSuccess("删除成功")
      }).catch(() => {})
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('system/rankingck/export', {
        ...this.queryParams
      }, `rankingck_${new Date().getTime()}.xlsx`)
    }
  }
}
</script>
