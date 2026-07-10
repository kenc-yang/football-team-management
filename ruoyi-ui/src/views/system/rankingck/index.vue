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
      <el-form-item label="赛季" prop="season">
        <el-input
          v-model="queryParams.season"
          placeholder="请输入赛季"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="比赛场次" prop="matchesPlayed">
        <el-input
          v-model="queryParams.matchesPlayed"
          placeholder="请输入比赛场次"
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
      <el-form-item label="净胜球" prop="goalDifference">
        <el-input
          v-model="queryParams.goalDifference"
          placeholder="请输入净胜球"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="积分" prop="points">
        <el-input
          v-model="queryParams.points"
          placeholder="请输入积分"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="排名位置" prop="rankingPosition">
        <el-input
          v-model="queryParams.rankingPosition"
          placeholder="请输入排名位置"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="主场战绩" prop="homeRecord">
        <el-input
          v-model="queryParams.homeRecord"
          placeholder="请输入主场战绩"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="客场战绩" prop="awayRecord">
        <el-input
          v-model="queryParams.awayRecord"
          placeholder="请输入客场战绩"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="最近5场战绩" prop="last5Games">
        <el-input
          v-model="queryParams.last5Games"
          placeholder="请输入最近5场战绩"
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
      <el-table-column label="排名ID" align="center" prop="rankingId" />
      <el-table-column label="球队ID" align="center" prop="teamId" />
      <el-table-column label="赛季" align="center" prop="season" />
      <el-table-column label="比赛场次" align="center" prop="matchesPlayed" />
      <el-table-column label="胜场" align="center" prop="wins" />
      <el-table-column label="平场" align="center" prop="draws" />
      <el-table-column label="负场" align="center" prop="losses" />
      <el-table-column label="进球数" align="center" prop="goalsFor" />
      <el-table-column label="失球数" align="center" prop="goalsAgainst" />
      <el-table-column label="净胜球" align="center" prop="goalDifference" />
      <el-table-column label="积分" align="center" prop="points" />
      <el-table-column label="排名位置" align="center" prop="rankingPosition" />
      <el-table-column label="主场战绩" align="center" prop="homeRecord" />
      <el-table-column label="客场战绩" align="center" prop="awayRecord" />
      <el-table-column label="最近5场战绩" align="center" prop="last5Games" />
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

    <!-- 添加或修改球队积分排名对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="500px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="80px">
        <el-form-item label="球队ID" prop="teamId">
          <el-input v-model="form.teamId" placeholder="请输入球队ID" />
        </el-form-item>
        <el-form-item label="赛季" prop="season">
          <el-input v-model="form.season" placeholder="请输入赛季" />
        </el-form-item>
        <el-form-item label="比赛场次" prop="matchesPlayed">
          <el-input v-model="form.matchesPlayed" placeholder="请输入比赛场次" />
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
        <el-form-item label="净胜球" prop="goalDifference">
          <el-input v-model="form.goalDifference" placeholder="请输入净胜球" />
        </el-form-item>
        <el-form-item label="积分" prop="points">
          <el-input v-model="form.points" placeholder="请输入积分" />
        </el-form-item>
        <el-form-item label="排名位置" prop="rankingPosition">
          <el-input v-model="form.rankingPosition" placeholder="请输入排名位置" />
        </el-form-item>
        <el-form-item label="主场战绩" prop="homeRecord">
          <el-input v-model="form.homeRecord" placeholder="请输入主场战绩" />
        </el-form-item>
        <el-form-item label="客场战绩" prop="awayRecord">
          <el-input v-model="form.awayRecord" placeholder="请输入客场战绩" />
        </el-form-item>
        <el-form-item label="最近5场战绩" prop="last5Games">
          <el-input v-model="form.last5Games" placeholder="请输入最近5场战绩" />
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
      // 球队积分排名表格数据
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
        season: null,
        matchesPlayed: null,
        wins: null,
        draws: null,
        losses: null,
        goalsFor: null,
        goalsAgainst: null,
        goalDifference: null,
        points: null,
        rankingPosition: null,
        homeRecord: null,
        awayRecord: null,
        last5Games: null,
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        teamId: [
          { required: true, message: "球队ID不能为空", trigger: "blur" }
        ],
        season: [
          { required: true, message: "赛季不能为空", trigger: "blur" }
        ],
      }
    }
  },
  created() {
    this.getList()
  },
  methods: {
    /** 查询球队积分排名列表 */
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
        rankingId: null,
        teamId: null,
        season: null,
        matchesPlayed: null,
        wins: null,
        draws: null,
        losses: null,
        goalsFor: null,
        goalsAgainst: null,
        goalDifference: null,
        points: null,
        rankingPosition: null,
        homeRecord: null,
        awayRecord: null,
        last5Games: null,
        createTime: null,
        updateTime: null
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
      this.ids = selection.map(item => item.rankingId)
      this.single = selection.length!==1
      this.multiple = !selection.length
    },
    /** 新增按钮操作 */
    handleAdd() {
      this.reset()
      this.open = true
      this.title = "添加球队积分排名"
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset()
      const rankingId = row.rankingId || this.ids
      getRankingck(rankingId).then(response => {
        this.form = response.data
        this.open = true
        this.title = "修改球队积分排名"
      })
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.rankingId != null) {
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
      const rankingIds = row.rankingId || this.ids
      this.$modal.confirm('是否确认删除球队积分排名编号为"' + rankingIds + '"的数据项？').then(function() {
        return delRankingck(rankingIds)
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
