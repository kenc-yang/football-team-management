<template>
  <div class="app-container football-dashboard">
    <!-- 顶部欢迎区域 -->
    <el-row :gutter="20">
      <el-col :span="24">
        <div class="dashboard-header">
          <div class="header-content">
            <h1 class="welcome-title">
              <i class="el-icon-trophy"></i>
              欢迎使用足球队联盟数据库管理系统
            </h1>
            <p class="welcome-subtitle">专业管理足球队、球员、比赛和统计数据</p>
          </div>
          <div class="header-extra">
            <div class="current-season">
              <span class="season-label">当前赛季：</span>
              <span class="season-value">2025-2026</span>
            </div>
          </div>
        </div>
      </el-col>
    </el-row>

    <!-- 数据统计卡片 -->
    <el-row :gutter="20" style="margin-top: 20px;">
      <!-- 球队总数 -->
      <el-col :xs="24" :sm="12" :lg="6">
        <el-card class="stat-card" shadow="hover">
          <div class="stat-content">
            <div class="stat-icon team-icon">
              <i class="el-icon-s-flag"></i>
            </div>
            <div class="stat-info">
              <div class="stat-title">球队总数</div>
              <div class="stat-value">{{ statistics.teamCount }}</div>
              <div class="stat-change">
                <span class="change-up">
                  <i class="el-icon-top"></i> +3 本赛季新增
                </span>
              </div>
            </div>
          </div>
        </el-card>
      </el-col>

      <!-- 注册球员 -->
      <el-col :xs="24" :sm="12" :lg="6">
        <el-card class="stat-card" shadow="hover">
          <div class="stat-content">
            <div class="stat-icon player-icon">
              <i class="el-icon-user-solid"></i>
            </div>
            <div class="stat-info">
              <div class="stat-title">注册球员</div>
              <div class="stat-value">{{ statistics.playerCount }}</div>
              <div class="stat-change">
                <span class="change-up">
                  <i class="el-icon-top"></i> +28 本月新增
                </span>
              </div>
            </div>
          </div>
        </el-card>
      </el-col>

      <!-- 比赛场次 -->
      <el-col :xs="24" :sm="12" :lg="6">
        <el-card class="stat-card" shadow="hover">
          <div class="stat-content">
            <div class="stat-icon match-icon">
              <i class="el-icon-medal"></i>
            </div>
            <div class="stat-info">
              <div class="stat-title">比赛场次</div>
              <div class="stat-value">{{ statistics.matchCount }}</div>
              <div class="stat-change">
                <span class="change-up">
                  <i class="el-icon-top"></i> +12 本周新增
                </span>
              </div>
            </div>
          </div>
        </el-card>
      </el-col>

      <!-- 总进球数 -->
      <el-col :xs="24" :sm="12" :lg="6">
        <el-card class="stat-card" shadow="hover">
          <div class="stat-content">
            <div class="stat-icon goal-icon">
              <i class="el-icon-star"></i>
            </div>
            <div class="stat-info">
              <div class="stat-title">总进球数</div>
              <div class="stat-value">{{ statistics.totalGoals }}</div>
              <div class="stat-change">
                <span class="change-neutral">
                  <i class="el-icon-right"></i> 场均 {{ statistics.avgGoalsPerMatch }}
                </span>
              </div>
            </div>
          </div>
        </el-card>
      </el-col>
    </el-row>

    <!-- 主要区域：积分榜和近期比赛 -->
    <el-row :gutter="20" style="margin-top: 20px;">
      <!-- 积分榜 -->
      <el-col :span="16">
        <el-card shadow="hover" class="main-card">
          <div slot="header" class="card-header">
            <span class="card-title">
              <i class="el-icon-s-data"></i>
              联盟积分榜
            </span>
            <el-button type="text" @click="goToRanking">查看完整榜单 ></el-button>
          </div>
          <el-table :data="rankings" style="width: 100%">
            <el-table-column prop="rank" label="排名" width="80">
              <template slot-scope="scope">
                <span class="rank-badge" :class="{
                  'rank-1': scope.row.rank === 1,
                  'rank-2': scope.row.rank === 2,
                  'rank-3': scope.row.rank === 3
                }">
                  {{ scope.row.rank }}
                </span>
              </template>
            </el-table-column>
            <el-table-column prop="teamName" label="球队" width="180">
              <template slot-scope="scope">
                <div class="team-cell">
                  <el-avatar :size="30" :src="scope.row.logo" style="margin-right: 10px;">
                    {{ (scope.row.teamName || '?').charAt(0) }}
                  </el-avatar>
                  <span>{{ scope.row.teamName || '未知球队' }}</span>
                </div>
              </template>
            </el-table-column>
            <el-table-column prop="played" label="赛" width="60" align="center"></el-table-column>
            <el-table-column prop="won" label="胜" width="60" align="center"></el-table-column>
            <el-table-column prop="drawn" label="平" width="60" align="center"></el-table-column>
            <el-table-column prop="lost" label="负" width="60" align="center"></el-table-column>
            <el-table-column prop="goalsFor" label="进" width="60" align="center"></el-table-column>
            <el-table-column prop="goalsAgainst" label="失" width="60" align="center"></el-table-column>
            <el-table-column prop="goalDifference" label="净" width="60" align="center">
              <template slot-scope="scope">
                <span :class="scope.row.goalDifference > 0 ? 'positive' : (scope.row.goalDifference < 0 ? 'negative' : '')">
                  {{ scope.row.goalDifference > 0 ? '+' + scope.row.goalDifference : scope.row.goalDifference }}
                </span>
              </template>
            </el-table-column>
            <el-table-column prop="points" label="积分" width="80" align="center">
              <template slot-scope="scope">
                <strong>{{ scope.row.points }}</strong>
              </template>
            </el-table-column>
            <el-table-column label="近况" width="120">
              <template slot-scope="scope">
                <div class="recent-form">
                  <span v-for="(result, index) in scope.row.recentForm" :key="index" 
                        class="form-badge" :class="result">
                    {{ result === 'W' ? '胜' : result === 'D' ? '平' : '负' }}
                  </span>
                </div>
              </template>
            </el-table-column>
          </el-table>
        </el-card>

        <!-- 射手榜 -->
        <el-card shadow="hover" style="margin-top: 20px;">
          <div slot="header" class="card-header">
            <span class="card-title">
              <i class="el-icon-trophy"></i>
              射手榜
            </span>
            <el-button type="text" @click="goToPlayers">查看完整榜单 ></el-button>
          </div>
          <div class="top-scorers">
            <div v-for="(player, index) in topScorers" :key="player.id" class="scorer-item">
              <div class="scorer-rank">{{ index + 1 }}</div>
              <div class="scorer-info">
                <el-avatar :size="40" :src="player.avatar" class="scorer-avatar">
                  {{ (player.name || '?').charAt(0) }}
                </el-avatar>
                <div class="scorer-details">
                  <div class="scorer-name">{{ player.name }}</div>
                  <div class="scorer-team">{{ player.team }} | {{ player.position }}</div>
                </div>
              </div>
              <div class="scorer-stats">
                <span class="goals-count">{{ player.goals }} 球</span>
                <span class="assists-count">{{ player.assists }} 助</span>
              </div>
            </div>
          </div>
        </el-card>
      </el-col>

      <!-- 右侧边栏：近期比赛和快捷操作 -->
      <el-col :span="8">
        <!-- 近期比赛 -->
        <el-card shadow="hover" class="side-card">
          <div slot="header" class="card-header">
            <span class="card-title">
              <i class="el-icon-date"></i>
              近期比赛
            </span>
            <el-button type="text" @click="goToMatches">查看赛程 ></el-button>
          </div>
          <div class="recent-matches">
            <div v-for="match in recentMatches" :key="match.id" class="match-item">
              <div class="match-date">{{ match.date }}</div>
              <div class="match-teams">
                <div class="team home-team">
                  <span class="team-name">{{ match.homeTeam }}</span>
                  <el-avatar :size="30" :src="match.homeLogo" class="team-logo">
                    {{ (match.homeTeam || '?').charAt(0) }}
                  </el-avatar>
                </div>
                <div class="match-score">
                  <span class="score" :class="{
                    'win': match.homeScore > match.awayScore,
                    'lose': match.homeScore < match.awayScore
                  }">{{ match.homeScore }}</span>
                  <span class="vs">-</span>
                  <span class="score" :class="{
                    'win': match.awayScore > match.homeScore,
                    'lose': match.awayScore < match.homeScore
                  }">{{ match.awayScore }}</span>
                </div>
                <div class="team away-team">
                  <el-avatar :size="30" :src="match.awayLogo" class="team-logo">
                    {{ (match.awayTeam || '?').charAt(0) }}
                  </el-avatar>
                  <span class="team-name">{{ match.awayTeam }}</span>
                </div>
              </div>
              <div class="match-status">
                <el-tag :type="match.status === '已完成' ? 'success' : 'info'" size="mini">
                  {{ match.status }}
                </el-tag>
              </div>
            </div>
          </div>
        </el-card>

        <!-- 快捷操作 -->
        <el-card shadow="hover" style="margin-top: 20px;">
          <div slot="header" class="card-header">
            <span class="card-title">
              <i class="el-icon-s-operation"></i>
              快捷操作
            </span>
          </div>
          <div class="quick-actions">
            <el-row :gutter="10">
              <el-col :span="12">
                <el-button type="primary" icon="el-icon-plus" class="action-btn" @click="handleAddTeam">
                  添加球队
                </el-button>
              </el-col>
              <el-col :span="12">
                <el-button type="success" icon="el-icon-user" class="action-btn" @click="handleAddPlayer">
                  添加球员
                </el-button>
              </el-col>
            </el-row>
            <el-row :gutter="10" style="margin-top: 10px;">
              <el-col :span="12">
                <el-button type="warning" icon="el-icon-medal" class="action-btn" @click="handleAddMatch">
                  添加比赛
                </el-button>
              </el-col>
              <el-col :span="12">
                <el-button type="info" icon="el-icon-data-line" class="action-btn" @click="handleStatistics">
                  数据统计
                </el-button>
              </el-col>
            </el-row>
            <el-row :gutter="10" style="margin-top: 10px;">
              <el-col :span="24">
                <el-button type="danger" icon="el-icon-s-promotion" class="action-btn" @click="handleReport">
                  生成报告
                </el-button>
              </el-col>
            </el-row>
          </div>
        </el-card>

        <!-- 系统公告 -->
        <el-card shadow="hover" style="margin-top: 20px;">
          <div slot="header" class="card-header">
            <span class="card-title">
              <i class="el-icon-message-solid"></i>
              系统公告
            </span>
          </div>
          <div class="announcements">
            <div v-for="announcement in announcements" :key="announcement.id" class="announcement-item">
              <div class="announcement-title">
                <i class="el-icon-info" style="color: #409EFF;"></i>
                {{ announcement.title }}
              </div>
              <div class="announcement-content">{{ announcement.content }}</div>
              <div class="announcement-time">{{ announcement.time }}</div>
            </div>
          </div>
        </el-card>
      </el-col>
    </el-row>

    <!-- 底部：数据更新信息 -->
    <el-row style="margin-top: 30px;">
      <el-col :span="24">
        <div class="dashboard-footer">
          <div class="footer-info">
            <i class="el-icon-refresh"></i>
            <span>数据最后更新于：{{ lastUpdateTime }}</span>
          </div>
          <div class="footer-actions">
            <el-button type="text" size="small" @click="refreshData">
              <i class="el-icon-refresh-right"></i>
              刷新数据
            </el-button>
            <el-button type="text" size="small" @click="exportData">
              <i class="el-icon-download"></i>
              导出数据
            </el-button>
          </div>
        </div>
      </el-col>
    </el-row>
  </div>
</template>

<script>
import { getDashboardAll } from '@/api/dashboard'

export default {
  name: 'FootballDashboard',
  data() {
    return {
      statistics: {
        teamCount: 0,
        playerCount: 0,
        matchCount: 0,
        totalGoals: 0,
        avgGoalsPerMatch: 0
      },
      rankings: [],
      topScorers: [],
      recentMatches: [],
      announcements: [],
      lastUpdateTime: ''
    }
  },
  mounted() {
    this.loadDashboardData()
  },
  methods: {
    async loadDashboardData() {
      this.loading = true
      try {
        console.log('=== 开始请求 dashboard/all ===')
        const result = await getDashboardAll()
        console.log('=== 响应数据 ===', JSON.stringify(result, null, 2))
        const data = result.data || {}
        this.statistics = data.statistics || this.statistics
        this.rankings = (data.rankings || []).map(item => ({
          ...item,
          recentForm: item.recentForm ? item.recentForm.split('-') : []
        }))
        this.topScorers = data.topScorers || []
        this.recentMatches = data.recentMatches || []
        this.announcements = data.announcements || []
        this.lastUpdateTime = new Date().toLocaleString('zh-CN')
      } catch (error) {
        console.error('加载仪表板数据失败:', error)
      } finally {
        this.loading = false
      }
    },
    goToRanking() {
      this.$router.push('/system/rankingck/index')
    },
    goToPlayers() {
      this.$router.push('/system/detailck/index')
    },
    goToMatches() {
      this.$router.push('/system/infock/index')
    },
    handleAddTeam() {
      this.$router.push('/system/teamck/index')
    },
    handleAddPlayer() {
      this.$router.push('/system/detailck/index')
    },
    handleAddMatch() {
      this.$router.push('/system/infock/index')
    },
    handleStatistics() {
      this.$router.push('/system/statsck/index')
    },
    handleReport() {
      this.$message.success('正在生成报告...')
    },
    refreshData() {
      this.loadDashboardData()
      this.$message.success('数据已刷新')
    },
    exportData() {
      this.$message.info('导出功能开发中...')
    }
  }
}
</script>

<style scoped>
.football-dashboard {
  background-color: #f5f7fa;
  padding: 20px;
}

.dashboard-header {
  background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
  border-radius: 10px;
  padding: 24px;
  color: white;
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
}

.welcome-title {
  font-size: 24px;
  font-weight: bold;
  margin-bottom: 8px;
  display: flex;
  align-items: center;
}

.welcome-title i {
  margin-right: 10px;
  font-size: 28px;
}

.welcome-subtitle {
  opacity: 0.9;
  font-size: 14px;
}

.current-season {
  background: rgba(255, 255, 255, 0.1);
  padding: 8px 16px;
  border-radius: 20px;
}

.season-label {
  opacity: 0.8;
}

.season-value {
  font-weight: bold;
  font-size: 18px;
}

/* 统计卡片样式 */
.stat-card {
  border-radius: 10px;
  border: none;
}

.stat-content {
  display: flex;
  align-items: center;
}

.stat-icon {
  width: 60px;
  height: 60px;
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  margin-right: 15px;
  font-size: 28px;
  color: white;
}

.team-icon { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); }
.player-icon { background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%); }
.match-icon { background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%); }
.goal-icon { background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%); }

.stat-info {
  flex: 1;
}

.stat-title {
  font-size: 14px;
  color: #909399;
  margin-bottom: 4px;
}

.stat-value {
  font-size: 28px;
  font-weight: bold;
  color: #303133;
  line-height: 1;
  margin-bottom: 4px;
}

.stat-change {
  font-size: 12px;
}

.change-up {
  color: #67C23A;
}

.change-neutral {
  color: #909399;
}

/* 积分榜样式 */
.main-card {
  border-radius: 10px;
}

.card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.card-title {
  font-size: 16px;
  font-weight: bold;
  display: flex;
  align-items: center;
}

.card-title i {
  margin-right: 8px;
  color: #409EFF;
}

.rank-badge {
  display: inline-block;
  width: 30px;
  height: 30px;
  border-radius: 50%;
  text-align: center;
  line-height: 30px;
  font-weight: bold;
  background: #F5F7FA;
  color: #606266;
}

.rank-1 {
  background: linear-gradient(135deg, #FFD700 0%, #FFA500 100%);
  color: white;
}

.rank-2 {
  background: linear-gradient(135deg, #C0C0C0 0%, #A9A9A9 100%);
  color: white;
}

.rank-3 {
  background: linear-gradient(135deg, #CD7F32 0%, #8B4513 100%);
  color: white;
}

.team-cell {
  display: flex;
  align-items: center;
}

.positive {
  color: #67C23A;
}

.negative {
  color: #F56C6C;
}

.recent-form {
  display: flex;
  gap: 4px;
}

.form-badge {
  width: 24px;
  height: 24px;
  border-radius: 4px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 12px;
  font-weight: bold;
  color: white;
}

.form-badge.W { background-color: #67C23A; }
.form-badge.D { background-color: #E6A23C; }
.form-badge.L { background-color: #F56C6C; }

/* 射手榜样式 */
.top-scorers {
  padding: 10px 0;
}

.scorer-item {
  display: flex;
  align-items: center;
  padding: 12px 0;
  border-bottom: 1px solid #ebeef5;
}

.scorer-item:last-child {
  border-bottom: none;
}

.scorer-rank {
  width: 40px;
  text-align: center;
  font-weight: bold;
  font-size: 18px;
  color: #909399;
}

.scorer-info {
  flex: 1;
  display: flex;
  align-items: center;
}

.scorer-avatar {
  margin-right: 12px;
}

.scorer-details {
  flex: 1;
}

.scorer-name {
  font-weight: bold;
  margin-bottom: 4px;
}

.scorer-team {
  font-size: 12px;
  color: #909399;
}

.scorer-stats {
  text-align: right;
}

.goals-count {
  display: block;
  font-weight: bold;
  font-size: 16px;
  color: #E6A23C;
}

.assists-count {
  display: block;
  font-size: 12px;
  color: #909399;
}

/* 近期比赛样式 */
.recent-matches {
  padding: 10px 0;
}

.match-item {
  padding: 16px 0;
  border-bottom: 1px solid #ebeef5;
}

.match-item:last-child {
  border-bottom: none;
}

.match-date {
  font-size: 12px;
  color: #909399;
  margin-bottom: 8px;
}

.match-teams {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 8px;
}

.team {
  flex: 1;
  display: flex;
  align-items: center;
}

.home-team {
  justify-content: flex-start;
}

.away-team {
  justify-content: flex-end;
}

.team-name {
  margin: 0 10px;
  font-weight: 500;
}

.match-score {
  display: flex;
  align-items: center;
  font-weight: bold;
  font-size: 18px;
}

.score {
  min-width: 30px;
  text-align: center;
}

.win {
  color: #67C23A;
}

.lose {
  color: #F56C6C;
}

.vs {
  margin: 0 10px;
  color: #909399;
}

.match-status {
  text-align: center;
}

/* 快捷操作样式 */
.quick-actions {
  padding: 10px 0;
}

.action-btn {
  width: 100%;
  margin-bottom: 8px;
}

/* 公告样式 */
.announcements {
  padding: 10px 0;
}

.announcement-item {
  padding: 12px 0;
  border-bottom: 1px solid #ebeef5;
}

.announcement-item:last-child {
  border-bottom: none;
}

.announcement-title {
  font-weight: bold;
  margin-bottom: 6px;
  display: flex;
  align-items: center;
}

.announcement-content {
  font-size: 14px;
  color: #606266;
  margin-bottom: 6px;
  line-height: 1.4;
}

.announcement-time {
  font-size: 12px;
  color: #909399;
}

/* 底部样式 */
.dashboard-footer {
  background: white;
  border-radius: 8px;
  padding: 16px;
  display: flex;
  justify-content: space-between;
  align-items: center;
  border: 1px solid #ebeef5;
}

.footer-info {
  display: flex;
  align-items: center;
  color: #909399;
  font-size: 14px;
}

.footer-info i {
  margin-right: 8px;
}

/* 响应式调整 */
@media screen and (max-width: 1200px) {
  .el-col-lg-6 {
    width: 50%;
  }
}

@media screen and (max-width: 768px) {
  .el-col-sm-12 {
    width: 100%;
  }
  
  .dashboard-header {
    flex-direction: column;
    align-items: flex-start;
  }
  
  .current-season {
    margin-top: 12px;
  }
}
</style>