<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="关联用户ID" prop="userId">
        <el-input
          v-model="queryParams.userId"
          placeholder="请输入关联用户ID"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="所属球队ID" prop="teamId">
        <el-input
          v-model="queryParams.teamId"
          placeholder="请输入所属球队ID"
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
      <el-form-item label="是否队长" prop="isCaptain">
        <el-input
          v-model="queryParams.isCaptain"
          placeholder="请输入是否队长"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="合同开始日期" prop="contractStart">
        <el-date-picker clearable
          v-model="queryParams.contractStart"
          type="date"
          value-format="yyyy-MM-dd"
          placeholder="请选择合同开始日期">
        </el-date-picker>
      </el-form-item>
      <el-form-item label="合同结束日期" prop="contractEnd">
        <el-date-picker clearable
          v-model="queryParams.contractEnd"
          type="date"
          value-format="yyyy-MM-dd"
          placeholder="请选择合同结束日期">
        </el-date-picker>
      </el-form-item>
      <el-form-item label="市场价值" prop="marketValue">
        <el-input
          v-model="queryParams.marketValue"
          placeholder="请输入市场价值"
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
      <el-table-column label="球员ID" align="center" prop="playerId" />
      <el-table-column label="关联用户ID" align="center" prop="userId" />
      <el-table-column label="所属球队ID" align="center" prop="teamId" />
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
      <el-table-column label="照片" align="center" prop="photoUrl" width="80">
        <template slot-scope="scope">
          <el-image
            :src="scope.row.photoUrl"
            :preview-src-list="[scope.row.photoUrl]"
            fit="cover"
            style="width: 50px; height: 50px; border-radius: 50%;">
            <div slot="error" class="image-slot">
              <i class="el-icon-picture-outline" style="font-size: 30px; color: #ccc;"></i>
            </div>
          </el-image>
        </template>
      </el-table-column>
      <el-table-column label="是否队长" align="center" prop="isCaptain" />
      <el-table-column label="状态" align="center" prop="playingStatus" />
      <el-table-column label="合同开始日期" align="center" prop="contractStart" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.contractStart, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="合同结束日期" align="center" prop="contractEnd" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.contractEnd, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="市场价值" align="center" prop="marketValue" />
      <el-table-column label="备注" align="center" prop="remark" />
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

    <!-- 添加或修改球员详细信息对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="500px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="80px">
        <el-form-item label="关联用户ID" prop="userId">
          <el-input v-model="form.userId" placeholder="请输入关联用户ID" />
        </el-form-item>
        <el-form-item label="所属球队ID" prop="teamId">
          <el-input v-model="form.teamId" placeholder="请输入所属球队ID" />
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
        <el-form-item label="是否队长" prop="isCaptain">
          <el-input v-model="form.isCaptain" placeholder="请输入是否队长" />
        </el-form-item>
        <el-form-item label="合同开始日期" prop="contractStart">
          <el-date-picker clearable
            v-model="form.contractStart"
            type="date"
            value-format="yyyy-MM-dd"
            placeholder="请选择合同开始日期">
          </el-date-picker>
        </el-form-item>
        <el-form-item label="合同结束日期" prop="contractEnd">
          <el-date-picker clearable
            v-model="form.contractEnd"
            type="date"
            value-format="yyyy-MM-dd"
            placeholder="请选择合同结束日期">
          </el-date-picker>
        </el-form-item>
        <el-form-item label="市场价值" prop="marketValue">
          <el-input v-model="form.marketValue" placeholder="请输入市场价值" />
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
      // 球员详细信息表格数据
      detailckList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        userId: null,
        teamId: null,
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
        isCaptain: null,
        playingStatus: null,
        contractStart: null,
        contractEnd: null,
        marketValue: null,
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        userId: [
          { required: true, message: "关联用户ID不能为空", trigger: "blur" }
        ],
      }
    }
  },
  created() {
    this.getList()
  },
  methods: {
    /** 查询球员详细信息列表 */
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
        playerId: null,
        userId: null,
        teamId: null,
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
        isCaptain: null,
        playingStatus: null,
        contractStart: null,
        contractEnd: null,
        marketValue: null,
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
      this.ids = selection.map(item => item.playerId)
      this.single = selection.length!==1
      this.multiple = !selection.length
    },
    /** 新增按钮操作 */
    handleAdd() {
      this.reset()
      this.open = true
      this.title = "添加球员详细信息"
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset()
      const playerId = row.playerId || this.ids
      getDetailck(playerId).then(response => {
        this.form = response.data
        this.open = true
        this.title = "修改球员详细信息"
      })
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.playerId != null) {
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
      const playerIds = row.playerId || this.ids
      this.$modal.confirm('是否确认删除球员详细信息编号为"' + playerIds + '"的数据项？').then(function() {
        return delDetailck(playerIds)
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
