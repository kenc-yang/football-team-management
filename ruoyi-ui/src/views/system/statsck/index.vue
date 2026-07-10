<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="比赛ID" prop="matchId">
        <el-input
          v-model="queryParams.matchId"
          placeholder="请输入比赛ID"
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
      <el-form-item label="球队ID" prop="teamId">
        <el-input
          v-model="queryParams.teamId"
          placeholder="请输入球队ID"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="是否首发" prop="isStarting">
        <el-input
          v-model="queryParams.isStarting"
          placeholder="请输入是否首发"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="出场时间(分钟)" prop="playingTime">
        <el-input
          v-model="queryParams.playingTime"
          placeholder="请输入出场时间(分钟)"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="进球数" prop="goals">
        <el-input
          v-model="queryParams.goals"
          placeholder="请输入进球数"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="助攻数" prop="assists">
        <el-input
          v-model="queryParams.assists"
          placeholder="请输入助攻数"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="射门次数" prop="shots">
        <el-input
          v-model="queryParams.shots"
          placeholder="请输入射门次数"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="射正次数" prop="shotsOnTarget">
        <el-input
          v-model="queryParams.shotsOnTarget"
          placeholder="请输入射正次数"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="传球次数" prop="passes">
        <el-input
          v-model="queryParams.passes"
          placeholder="请输入传球次数"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="成功传球次数" prop="successfulPasses">
        <el-input
          v-model="queryParams.successfulPasses"
          placeholder="请输入成功传球次数"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="控球时间(秒)" prop="possessionTime">
        <el-input
          v-model="queryParams.possessionTime"
          placeholder="请输入控球时间(秒)"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="抢断次数" prop="tackles">
        <el-input
          v-model="queryParams.tackles"
          placeholder="请输入抢断次数"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="拦截次数" prop="interceptions">
        <el-input
          v-model="queryParams.interceptions"
          placeholder="请输入拦截次数"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="犯规次数" prop="fouls">
        <el-input
          v-model="queryParams.fouls"
          placeholder="请输入犯规次数"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="黄牌数" prop="yellowCards">
        <el-input
          v-model="queryParams.yellowCards"
          placeholder="请输入黄牌数"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="红牌数" prop="redCards">
        <el-input
          v-model="queryParams.redCards"
          placeholder="请输入红牌数"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="扑救次数" prop="saves">
        <el-input
          v-model="queryParams.saves"
          placeholder="请输入扑救次数"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="本场评分" prop="rating">
        <el-input
          v-model="queryParams.rating"
          placeholder="请输入本场评分"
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
      <el-table-column label="统计ID" align="center" prop="statId" />
      <el-table-column label="比赛ID" align="center" prop="matchId" />
      <el-table-column label="球员ID" align="center" prop="playerId" />
      <el-table-column label="球队ID" align="center" prop="teamId" />
      <el-table-column label="是否首发" align="center" prop="isStarting" />
      <el-table-column label="出场时间(分钟)" align="center" prop="playingTime" />
      <el-table-column label="进球数" align="center" prop="goals" />
      <el-table-column label="助攻数" align="center" prop="assists" />
      <el-table-column label="射门次数" align="center" prop="shots" />
      <el-table-column label="射正次数" align="center" prop="shotsOnTarget" />
      <el-table-column label="传球次数" align="center" prop="passes" />
      <el-table-column label="成功传球次数" align="center" prop="successfulPasses" />
      <el-table-column label="控球时间(秒)" align="center" prop="possessionTime" />
      <el-table-column label="抢断次数" align="center" prop="tackles" />
      <el-table-column label="拦截次数" align="center" prop="interceptions" />
      <el-table-column label="犯规次数" align="center" prop="fouls" />
      <el-table-column label="黄牌数" align="center" prop="yellowCards" />
      <el-table-column label="红牌数" align="center" prop="redCards" />
      <el-table-column label="扑救次数" align="center" prop="saves" />
      <el-table-column label="本场评分" align="center" prop="rating" />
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

    <!-- 添加或修改球员比赛数据对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="500px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="80px">
        <el-form-item label="比赛ID" prop="matchId">
          <el-input v-model="form.matchId" placeholder="请输入比赛ID" />
        </el-form-item>
        <el-form-item label="球员ID" prop="playerId">
          <el-input v-model="form.playerId" placeholder="请输入球员ID" />
        </el-form-item>
        <el-form-item label="球队ID" prop="teamId">
          <el-input v-model="form.teamId" placeholder="请输入球队ID" />
        </el-form-item>
        <el-form-item label="是否首发" prop="isStarting">
          <el-input v-model="form.isStarting" placeholder="请输入是否首发" />
        </el-form-item>
        <el-form-item label="出场时间(分钟)" prop="playingTime">
          <el-input v-model="form.playingTime" placeholder="请输入出场时间(分钟)" />
        </el-form-item>
        <el-form-item label="进球数" prop="goals">
          <el-input v-model="form.goals" placeholder="请输入进球数" />
        </el-form-item>
        <el-form-item label="助攻数" prop="assists">
          <el-input v-model="form.assists" placeholder="请输入助攻数" />
        </el-form-item>
        <el-form-item label="射门次数" prop="shots">
          <el-input v-model="form.shots" placeholder="请输入射门次数" />
        </el-form-item>
        <el-form-item label="射正次数" prop="shotsOnTarget">
          <el-input v-model="form.shotsOnTarget" placeholder="请输入射正次数" />
        </el-form-item>
        <el-form-item label="传球次数" prop="passes">
          <el-input v-model="form.passes" placeholder="请输入传球次数" />
        </el-form-item>
        <el-form-item label="成功传球次数" prop="successfulPasses">
          <el-input v-model="form.successfulPasses" placeholder="请输入成功传球次数" />
        </el-form-item>
        <el-form-item label="控球时间(秒)" prop="possessionTime">
          <el-input v-model="form.possessionTime" placeholder="请输入控球时间(秒)" />
        </el-form-item>
        <el-form-item label="抢断次数" prop="tackles">
          <el-input v-model="form.tackles" placeholder="请输入抢断次数" />
        </el-form-item>
        <el-form-item label="拦截次数" prop="interceptions">
          <el-input v-model="form.interceptions" placeholder="请输入拦截次数" />
        </el-form-item>
        <el-form-item label="犯规次数" prop="fouls">
          <el-input v-model="form.fouls" placeholder="请输入犯规次数" />
        </el-form-item>
        <el-form-item label="黄牌数" prop="yellowCards">
          <el-input v-model="form.yellowCards" placeholder="请输入黄牌数" />
        </el-form-item>
        <el-form-item label="红牌数" prop="redCards">
          <el-input v-model="form.redCards" placeholder="请输入红牌数" />
        </el-form-item>
        <el-form-item label="扑救次数" prop="saves">
          <el-input v-model="form.saves" placeholder="请输入扑救次数" />
        </el-form-item>
        <el-form-item label="本场评分" prop="rating">
          <el-input v-model="form.rating" placeholder="请输入本场评分" />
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
      // 球员比赛数据表格数据
      statsckList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        matchId: null,
        playerId: null,
        teamId: null,
        isStarting: null,
        playingTime: null,
        goals: null,
        assists: null,
        shots: null,
        shotsOnTarget: null,
        passes: null,
        successfulPasses: null,
        possessionTime: null,
        tackles: null,
        interceptions: null,
        fouls: null,
        yellowCards: null,
        redCards: null,
        saves: null,
        rating: null,
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        matchId: [
          { required: true, message: "比赛ID不能为空", trigger: "blur" }
        ],
        playerId: [
          { required: true, message: "球员ID不能为空", trigger: "blur" }
        ],
        teamId: [
          { required: true, message: "球队ID不能为空", trigger: "blur" }
        ],
      }
    }
  },
  created() {
    this.getList()
  },
  methods: {
    /** 查询球员比赛数据列表 */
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
        statId: null,
        matchId: null,
        playerId: null,
        teamId: null,
        isStarting: null,
        playingTime: null,
        goals: null,
        assists: null,
        shots: null,
        shotsOnTarget: null,
        passes: null,
        successfulPasses: null,
        possessionTime: null,
        tackles: null,
        interceptions: null,
        fouls: null,
        yellowCards: null,
        redCards: null,
        saves: null,
        rating: null,
        createBy: null,
        createTime: null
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
      this.ids = selection.map(item => item.statId)
      this.single = selection.length!==1
      this.multiple = !selection.length
    },
    /** 新增按钮操作 */
    handleAdd() {
      this.reset()
      this.open = true
      this.title = "添加球员比赛数据"
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset()
      const statId = row.statId || this.ids
      getStatsck(statId).then(response => {
        this.form = response.data
        this.open = true
        this.title = "修改球员比赛数据"
      })
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.statId != null) {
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
      const statIds = row.statId || this.ids
      this.$modal.confirm('是否确认删除球员比赛数据编号为"' + statIds + '"的数据项？').then(function() {
        return delStatsck(statIds)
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
