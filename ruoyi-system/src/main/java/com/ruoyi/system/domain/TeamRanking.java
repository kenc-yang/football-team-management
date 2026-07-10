package com.ruoyi.system.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 球队积分排名对象 team_ranking
 * 
 * @author ck
 * @date 2025-12-08
 */
public class TeamRanking extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 排名ID */
    private Long rankingId;

    /** 球队ID */
    @Excel(name = "球队ID")
    private Long teamId;

    /** 赛季 */
    @Excel(name = "赛季")
    private String season;

    /** 比赛场次 */
    @Excel(name = "比赛场次")
    private Long matchesPlayed;

    /** 胜场 */
    @Excel(name = "胜场")
    private Long wins;

    /** 平场 */
    @Excel(name = "平场")
    private Long draws;

    /** 负场 */
    @Excel(name = "负场")
    private Long losses;

    /** 进球数 */
    @Excel(name = "进球数")
    private Long goalsFor;

    /** 失球数 */
    @Excel(name = "失球数")
    private Long goalsAgainst;

    /** 净胜球 */
    @Excel(name = "净胜球")
    private Long goalDifference;

    /** 积分 */
    @Excel(name = "积分")
    private Long points;

    /** 排名位置 */
    @Excel(name = "排名位置")
    private Long rankingPosition;

    /** 主场战绩 */
    @Excel(name = "主场战绩")
    private String homeRecord;

    /** 客场战绩 */
    @Excel(name = "客场战绩")
    private String awayRecord;

    /** 最近5场战绩 */
    @Excel(name = "最近5场战绩")
    private String last5Games;

    public void setRankingId(Long rankingId) 
    {
        this.rankingId = rankingId;
    }

    public Long getRankingId() 
    {
        return rankingId;
    }

    public void setTeamId(Long teamId) 
    {
        this.teamId = teamId;
    }

    public Long getTeamId() 
    {
        return teamId;
    }

    public void setSeason(String season) 
    {
        this.season = season;
    }

    public String getSeason() 
    {
        return season;
    }

    public void setMatchesPlayed(Long matchesPlayed) 
    {
        this.matchesPlayed = matchesPlayed;
    }

    public Long getMatchesPlayed() 
    {
        return matchesPlayed;
    }

    public void setWins(Long wins) 
    {
        this.wins = wins;
    }

    public Long getWins() 
    {
        return wins;
    }

    public void setDraws(Long draws) 
    {
        this.draws = draws;
    }

    public Long getDraws() 
    {
        return draws;
    }

    public void setLosses(Long losses) 
    {
        this.losses = losses;
    }

    public Long getLosses() 
    {
        return losses;
    }

    public void setGoalsFor(Long goalsFor) 
    {
        this.goalsFor = goalsFor;
    }

    public Long getGoalsFor() 
    {
        return goalsFor;
    }

    public void setGoalsAgainst(Long goalsAgainst) 
    {
        this.goalsAgainst = goalsAgainst;
    }

    public Long getGoalsAgainst() 
    {
        return goalsAgainst;
    }

    public void setGoalDifference(Long goalDifference) 
    {
        this.goalDifference = goalDifference;
    }

    public Long getGoalDifference() 
    {
        return goalDifference;
    }

    public void setPoints(Long points) 
    {
        this.points = points;
    }

    public Long getPoints() 
    {
        return points;
    }

    public void setRankingPosition(Long rankingPosition) 
    {
        this.rankingPosition = rankingPosition;
    }

    public Long getRankingPosition() 
    {
        return rankingPosition;
    }

    public void setHomeRecord(String homeRecord) 
    {
        this.homeRecord = homeRecord;
    }

    public String getHomeRecord() 
    {
        return homeRecord;
    }

    public void setAwayRecord(String awayRecord) 
    {
        this.awayRecord = awayRecord;
    }

    public String getAwayRecord() 
    {
        return awayRecord;
    }

    public void setLast5Games(String last5Games) 
    {
        this.last5Games = last5Games;
    }

    public String getLast5Games() 
    {
        return last5Games;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("rankingId", getRankingId())
            .append("teamId", getTeamId())
            .append("season", getSeason())
            .append("matchesPlayed", getMatchesPlayed())
            .append("wins", getWins())
            .append("draws", getDraws())
            .append("losses", getLosses())
            .append("goalsFor", getGoalsFor())
            .append("goalsAgainst", getGoalsAgainst())
            .append("goalDifference", getGoalDifference())
            .append("points", getPoints())
            .append("rankingPosition", getRankingPosition())
            .append("homeRecord", getHomeRecord())
            .append("awayRecord", getAwayRecord())
            .append("last5Games", getLast5Games())
            .append("createTime", getCreateTime())
            .append("updateTime", getUpdateTime())
            .toString();
    }
}
