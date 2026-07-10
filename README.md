# ⚽ 足球队数据管理系统 — Football Team Data Management

<div align="center">

![Java](https://img.shields.io/badge/Java-8-ED8B00?logo=openjdk&logoColor=white)
![Spring Boot](https://img.shields.io/badge/Spring_Boot-2.5-6DB33F?logo=springboot&logoColor=white)
![Vue](https://img.shields.io/badge/Vue-2.x-4FC08D?logo=vuedotjs&logoColor=white)
![RuoYi](https://img.shields.io/badge/RuoYi-3.9-important)
![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?logo=mysql&logoColor=white)
![Druid](https://img.shields.io/badge/Druid-1.2-2B579A)
![License](https://img.shields.io/badge/license-MIT-green)

**基于若依框架的足球队全方位数据管理平台 | Spring Boot + Vue 前后端分离**

</div>

---

## 📋 项目简介

> 🔗 **简历引用链接**：[github.com/kenc-yang/football-team-management](https://github.com/kenc-yang/football-team-management)

足球队数据管理系统是一个面向足球俱乐部和赛事组织的综合管理平台，基于 **RuoYi（若依）** 框架进行二次开发，采用 **Spring Boot 2.5 + Vue 2** 前后端分离架构。系统涵盖球队、球员、赛事、转会、球迷互动及数据统计等核心业务模块，提供完整的 CRUD 管理和数据可视化仪表盘。

**核心亮点：**
- ⚽ **全生命周期管理** — 覆盖球队→球员→赛事→转会的完整业务链路
- 📊 **数据可视化** — ECharts 驱动的仪表盘，实时展示球队排名、射手榜、比赛数据
- 👥 **球迷生态** — 球迷信息管理、留言互动、球员支持，构建社区化体验
- 📰 **新闻资讯** — 内置足球新闻模块，支持富文本编辑与发布
- 🔄 **代码生成** — 集成若依代码生成器，快速生成 CRUD 业务模板

**适用场景：** 足球俱乐部数据管理、校园足球队管理、业余联赛数据统计、球迷社区运营

---

## 🏗️ 技术架构

```
┌──────────────────────────────────────────────────────┐
│                Vue 2 前端 (ruoyi-ui)                  │
│    Element UI · ECharts · Axios · Vuex · Vue Router   │
├──────────────────────────────────────────────────────┤
│             RESTful API (HTTP/JSON)                    │
├──────────────────────────────────────────────────────┤
│         Spring Boot 2.5 (若依 ruoyi-admin)            │
│    Controller → Service → Mapper → MyBatis             │
│    Apache Shiro · JWT · Swagger · Druid               │
├──────────────────────────────────────────────────────┤
│         MySQL 8.0 (持久化)    Redis (缓存/会话)       │
└──────────────────────────────────────────────────────┘
```

---

## 📁 项目结构

```
football-team-management/
├── sql/                              # 数据库脚本
│   └── keshe.sql                     # 完整建表 + 初始数据
├── ruoyi-admin/                      # 主应用模块 (控制器 + 配置)
│   └── src/main/java/com/ruoyi/
│       └── web/controller/
│           ├── FootballTeamController.java        # 球队管理
│           ├── PlayerDetailController.java        # 球员管理
│           ├── MatchInfoController.java           # 比赛管理
│           ├── CompetitionTypeController.java     # 赛事类型
│           ├── TransferRecordController.java      # 转会记录
│           ├── PlayerMatchStatsController.java    # 球员比赛统计
│           ├── TeamRankingController.java         # 球队排名
│           ├── FanDetailController.java           # 球迷信息
│           ├── FanMessagesController.java         # 球迷留言
│           ├── FootballNewsController.java        # 足球新闻
│           └── DashboardController.java           # 数据仪表盘
├── ruoyi-system/                     # 业务模块 (实体/Mapper/Service)
│   └── src/main/java/com/ruoyi/system/
│       ├── domain/                   # 实体类 (10个业务实体 + 3个视图)
│       ├── mapper/                   # MyBatis Mapper (含自定义SQL)
│       └── service/                  # 业务接口 + 实现
├── ruoyi-framework/                  # 框架核心模块
├── ruoyi-common/                     # 通用工具模块
├── ruoyi-generator/                  # 代码生成器模块
├── ruoyi-ui/                         # Vue 前端项目
│   └── src/views/
│       ├── dashboard/                # 数据仪表盘
│       └── system/
│           ├── teamck/               # 球队管理页
│           ├── detailck/             # 球员详情页
│           ├── infock/               # 比赛信息页
│           ├── typeck/               # 赛事类型页
│           ├── recordck/             # 转会记录页
│           ├── statsck/              # 球员统计页
│           ├── rankingck/            # 球队排名页
│           ├── messagesck/           # 球迷留言页
│           └── newsck/               # 足球新闻页
├── bin/                              # 脚本工具 (clean/package/run)
├── start.bat / stop.bat              # Windows 启动/停止脚本
└── ry.sh                             # Linux 启动脚本
```

---

## ✨ 功能模块

| 模块 | 功能描述 | 关键字段 |
|------|----------|----------|
| ⚽ 球队管理 | 球队信息 CRUD、队徽上传、球员人数统计 | 队名、主教练、主场、成立年份 |
| 👤 球员管理 | 球员信息管理、位置分类、所属球队关联 | 姓名、位置、号码、国籍、身价 |
| 🏆 赛事管理 | 赛事类型定义、赛季周期、状态管理 | 英超/欧冠/足总杯等 |
| 📅 比赛管理 | 比赛日程、主客队、比分记录、状态跟踪 | 比赛时间、比分、赛事类型 |
| 🔄 转会记录 | 球员转会历史、转入转出、转会费跟踪 | 原球队、新球队、转会费 |
| 📊 球员统计 | 球员比赛数据（进球/助攻/黄牌/红牌） | 出场次数、进球、助攻 |
| 🏅 球队排名 | 多维度排名数据展示、胜平负统计 | 积分、胜/平/负、净胜球 |
| 🙋 球迷管理 | 球迷档案、喜爱球队/球员、会员等级 | 会员等级、留言数、点赞数 |
| 💬 球迷留言 | 球迷互动留言、回复管理、公开/私密 | 留言内容、回复、状态 |
| 📰 足球新闻 | 新闻发布、富文本编辑、发布管理 | 标题、内容、状态 |
| 📈 数据仪表盘 | ECharts 可视化图表、关键指标概览 | 球队统计、排名趋势 |

---

## 🚀 快速开始

### 环境要求

| 环境 | 版本 | 说明 |
|------|------|------|
| JDK | 1.8+ | 后端运行环境 |
| Maven | 3.6+ | 依赖管理 |
| MySQL | 8.0+ | 数据库 |
| Redis | 6.0+ | 缓存与会话管理 |
| Node.js | 14+ | 前端构建 |

### 1. 数据库初始化

```sql
-- 创建数据库
CREATE DATABASE keshe CHARACTER SET utf8mb4;

-- 导入建表和数据（包含测试数据）
USE keshe;
source sql/keshe.sql;
```

### 2. 配置并启动 Redis

```bash
redis-server                          # Windows
docker run -d -p 6379:6379 redis      # Docker
```

### 3. 启动后端

```bash
# 方式一：脚本启动
start.bat                             # Windows
sh ry.sh start                        # Linux

# 方式二：Maven 启动
cd ruoyi-admin
mvn spring-boot:run
```

启动成功后访问：`http://localhost:8080`

> 💡 数据库连接等敏感配置已改为环境变量占位符，详见 `ruoyi-admin/src/main/resources/application-druid.yml`。

### 4. 启动前端

```bash
cd ruoyi-ui
npm install
npm run dev
```

前端访问：`http://localhost:80`，默认对接后端 `/dev-api`。

---

## 🧪 测试账号

| 用户名 | 密码 | 角色 |
|--------|------|------|
| admin | admin123 | 超级管理员 |
| ry | admin123 | 普通用户 |

---

## 📡 API 接口概览

### 球队管理
| 方法 | 接口 | 说明 |
|------|------|------|
| GET | `/system/team/list` | 球队列表（分页） |
| POST | `/system/team` | 新增球队 |
| PUT | `/system/team` | 修改球队 |
| DELETE | `/system/team/{ids}` | 删除球队 |
| GET | `/system/team/{id}` | 球队详情 |

### 球员管理
| 方法 | 接口 | 说明 |
|------|------|------|
| GET | `/system/player/list` | 球员列表 |
| POST | `/system/player` | 新增球员 |
| PUT | `/system/player` | 修改球员 |
| DELETE | `/system/player/{ids}` | 删除球员 |

### 比赛管理
| 方法 | 接口 | 说明 |
|------|------|------|
| GET | `/system/match/list` | 比赛列表 |
| POST | `/system/match` | 新增比赛 |
| PUT | `/system/match` | 修改比赛 |

### 转会记录
| 方法 | 接口 | 说明 |
|------|------|------|
| GET | `/system/transfer/list` | 转会记录列表 |
| POST | `/system/transfer` | 新增转会记录 |

### 球迷 & 留言
| 方法 | 接口 | 说明 |
|------|------|------|
| GET | `/system/fan/list` | 球迷列表 |
| POST | `/system/messages` | 新增留言 |
| GET | `/system/messages/list` | 留言列表 |
| PUT | `/system/messages` | 回复留言 |

### 新闻 & 统计
| 方法 | 接口 | 说明 |
|------|------|------|
| GET | `/system/news/list` | 新闻列表 |
| POST | `/system/news` | 发布新闻 |
| GET | `/system/stats/list` | 球员统计 |
| GET | `/system/ranking/list` | 球队排名 |
| GET | `/dashboard/chart` | 仪表盘图表数据 |

---

## 🗄️ 数据库设计

核心业务表 10 张：

| 表名 | 说明 | 关键字段 |
|------|------|----------|
| `competition_type` | 赛事类型 | type_id, type_name, type_code, season |
| `football_team` | 足球队 | team_id, team_name, coach, home_stadium |
| `player_detail` | 球员详情 | player_id, team_id, name, position, number |
| `match_info` | 比赛信息 | match_id, home/away_team, score, type_id |
| `transfer_record` | 转会记录 | record_id, player_id, from/to_team, fee |
| `player_match_stats` | 球员比赛统计 | stats_id, player/match_id, goals, assists |
| `team_ranking` | 球队排名 | rank_id, team_id, points, wins/draws/losses |
| `fan_detail` | 球迷信息 | fan_id, user_id, favorite_team/player, level |
| `fan_messages` | 球迷留言 | message_id, fan/player_id, content, reply |
| `football_news` | 足球新闻 | news_id, title, content, status |

另有 3 个视图（`v_match_detail`, `v_player_stats`, `v_team_ranking`）用于报表和仪表盘展示。

---

## 📄 License

本项目采用 [MIT License](LICENSE) 开源协议。

---

<p align="center">
  <b>Built with ❤️ by <a href="https://github.com/kenc-yang">kenc-yang</a></b>
</p>
