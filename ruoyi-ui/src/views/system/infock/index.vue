<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="比赛编号" prop="matchCode">
        <el-input
          v-model="queryParams.matchCode"
          placeholder="请输入比赛编号"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="主队ID" prop="homeTeamId">
        <el-input
          v-model="queryParams.homeTeamId"
          placeholder="请输入主队ID"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="客队ID" prop="awayTeamId">
        <el-input
          v-model="queryParams.awayTeamId"
          placeholder="请输入客队ID"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="比赛日期" prop="matchDate">
        <el-date-picker clearable
          v-model="queryParams.matchDate"
          type="date"
          value-format="yyyy-MM-dd"
          placeholder="请选择比赛日期">
        </el-date-picker>
      </el-form-item>
      <el-form-item label="比赛时间" prop="matchTime">
        <el-date-picker clearable
          v-model="queryParams.matchTime"
          type="date"
          value-format="yyyy-MM-dd"
          placeholder="请选择比赛时间">
        </el-date-picker>
      </el-form-item>
      <el-form-item label="比赛场馆" prop="stadium">
        <el-input
          v-model="queryParams.stadium"
          placeholder="请输入比赛场馆"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="轮次" prop="roundNumber">
        <el-input
          v-model="queryParams.roundNumber"
          placeholder="请输入轮次"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="主队得分" prop="homeScore">
        <el-input
          v-model="queryParams.homeScore"
          placeholder="请输入主队得分"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="客队得分" prop="awayScore">
        <el-input
          v-model="queryParams.awayScore"
          placeholder="请输入客队得分"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="主队获得积分" prop="homePoints">
        <el-input
          v-model="queryParams.homePoints"
          placeholder="请输入主队获得积分"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="客队获得积分" prop="awayPoints">
        <el-input
          v-model="queryParams.awayPoints"
          placeholder="请输入客队获得积分"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="比赛结果" prop="result">
        <el-input
          v-model="queryParams.result"
          placeholder="请输入比赛结果"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="观众人数" prop="attendance">
        <el-input
          v-model="queryParams.attendance"
          placeholder="请输入观众人数"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="裁判" prop="referee">
        <el-input
          v-model="queryParams.referee"
          placeholder="请输入裁判"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="天气" prop="weather">
        <el-input
          v-model="queryParams.weather"
          placeholder="请输入天气"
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
          v-hasPermi="['system:infock:add']"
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
          v-hasPermi="['system:infock:edit']"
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
          v-hasPermi="['system:infock:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['system:infock:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="infockList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="比赛ID" align="center" prop="matchId" />
      <el-table-column label="比赛编号" align="center" prop="matchCode" />
      <el-table-column label="主队ID" align="center" prop="homeTeamId" />
      <el-table-column label="客队ID" align="center" prop="awayTeamId" />
      <el-table-column label="比赛日期" align="center" prop="matchDate" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.matchDate, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="比赛时间" align="center" prop="matchTime" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.matchTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="比赛场馆" align="center" prop="stadium" />
      <el-table-column label="赛事类型" align="center" prop="competitionType" />
      <el-table-column label="轮次" align="center" prop="roundNumber" />
      <el-table-column label="主队得分" align="center" prop="homeScore" />
      <el-table-column label="客队得分" align="center" prop="awayScore" />
      <el-table-column label="主队获得积分" align="center" prop="homePoints" />
      <el-table-column label="客队获得积分" align="center" prop="awayPoints" />
      <el-table-column label="比赛结果" align="center" prop="result" />
      <el-table-column label="状态" align="center" prop="matchStatus" />
      <el-table-column label="观众人数" align="center" prop="attendance" />
      <el-table-column label="裁判" align="center" prop="referee" />
      <el-table-column label="天气" align="center" prop="weather" />
      <el-table-column label="备注" align="center" prop="remark" />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['system:infock:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['system:infock:remove']"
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

    <!-- 添加或修改比赛信息对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="500px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="80px">
        <el-form-item label="比赛编号" prop="matchCode">
          <el-input v-model="form.matchCode" placeholder="请输入比赛编号" />
        </el-form-item>
        <el-form-item label="主队ID" prop="homeTeamId">
          <el-input v-model="form.homeTeamId" placeholder="请输入主队ID" />
        </el-form-item>
        <el-form-item label="客队ID" prop="awayTeamId">
          <el-input v-model="form.awayTeamId" placeholder="请输入客队ID" />
        </el-form-item>
        <el-form-item label="比赛日期" prop="matchDate">
          <el-date-picker clearable
            v-model="form.matchDate"
            type="date"
            value-format="yyyy-MM-dd"
            placeholder="请选择比赛日期">
          </el-date-picker>
        </el-form-item>
        <el-form-item label="比赛时间" prop="matchTime">
          <el-date-picker clearable
            v-model="form.matchTime"
            type="date"
            value-format="yyyy-MM-dd"
            placeholder="请选择比赛时间">
          </el-date-picker>
        </el-form-item>
        <el-form-item label="比赛场馆" prop="stadium">
          <el-input v-model="form.stadium" placeholder="请输入比赛场馆" />
        </el-form-item>
        <el-form-item label="轮次" prop="roundNumber">
          <el-input v-model="form.roundNumber" placeholder="请输入轮次" />
        </el-form-item>
        <el-form-item label="主队得分" prop="homeScore">
          <el-input v-model="form.homeScore" placeholder="请输入主队得分" />
        </el-form-item>
        <el-form-item label="客队得分" prop="awayScore">
          <el-input v-model="form.awayScore" placeholder="请输入客队得分" />
        </el-form-item>
        <el-form-item label="主队获得积分" prop="homePoints">
          <el-input v-model="form.homePoints" placeholder="请输入主队获得积分" />
        </el-form-item>
        <el-form-item label="客队获得积分" prop="awayPoints">
          <el-input v-model="form.awayPoints" placeholder="请输入客队获得积分" />
        </el-form-item>
        <el-form-item label="比赛结果" prop="result">
          <el-input v-model="form.result" placeholder="请输入比赛结果" />
        </el-form-item>
        <el-form-item label="观众人数" prop="attendance">
          <el-input v-model="form.attendance" placeholder="请输入观众人数" />
        </el-form-item>
        <el-form-item label="裁判" prop="referee">
          <el-input v-model="form.referee" placeholder="请输入裁判" />
        </el-form-item>
        <el-form-item label="天气" prop="weather">
          <el-input v-model="form.weather" placeholder="请输入天气" />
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
import { listInfock, getInfock, delInfock, addInfock, updateInfock } from "@/api/system/infock"

export default {
  name: "Infock",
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
      // 比赛信息表格数据
      infockList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        matchCode: null,
        homeTeamId: null,
        awayTeamId: null,
        matchDate: null,
        matchTime: null,
        stadium: null,
        competitionType: null,
        roundNumber: null,
        homeScore: null,
        awayScore: null,
        homePoints: null,
        awayPoints: null,
        result: null,
        matchStatus: null,
        attendance: null,
        referee: null,
        weather: null,
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        matchCode: [
          { required: true, message: "比赛编号不能为空", trigger: "blur" }
        ],
        homeTeamId: [
          { required: true, message: "主队ID不能为空", trigger: "blur" }
        ],
        awayTeamId: [
          { required: true, message: "客队ID不能为空", trigger: "blur" }
        ],
        matchDate: [
          { required: true, message: "比赛日期不能为空", trigger: "blur" }
        ],
      }
    }
  },
  created() {
    this.getList()
  },
  methods: {
    /** 查询比赛信息列表 */
    getList() {
      this.loading = true
      listInfock(this.queryParams).then(response => {
        this.infockList = response.rows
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
        matchId: null,
        matchCode: null,
        homeTeamId: null,
        awayTeamId: null,
        matchDate: null,
        matchTime: null,
        stadium: null,
        competitionType: null,
        roundNumber: null,
        homeScore: null,
        awayScore: null,
        homePoints: null,
        awayPoints: null,
        result: null,
        matchStatus: null,
        attendance: null,
        referee: null,
        weather: null,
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
      this.ids = selection.map(item => item.matchId)
      this.single = selection.length!==1
      this.multiple = !selection.length
    },
    /** 新增按钮操作 */
    handleAdd() {
      this.reset()
      this.open = true
      this.title = "添加比赛信息"
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset()
      const matchId = row.matchId || this.ids
      getInfock(matchId).then(response => {
        this.form = response.data
        this.open = true
        this.title = "修改比赛信息"
      })
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.matchId != null) {
            updateInfock(this.form).then(response => {
              this.$modal.msgSuccess("修改成功")
              this.open = false
              this.getList()
            })
          } else {
            addInfock(this.form).then(response => {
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
      const matchIds = row.matchId || this.ids
      this.$modal.confirm('是否确认删除比赛信息编号为"' + matchIds + '"的数据项？').then(function() {
        return delInfock(matchIds)
      }).then(() => {
        this.getList()
        this.$modal.msgSuccess("删除成功")
      }).catch(() => {})
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('system/infock/export', {
        ...this.queryParams
      }, `infock_${new Date().getTime()}.xlsx`)
    }
  }
}
</script>
