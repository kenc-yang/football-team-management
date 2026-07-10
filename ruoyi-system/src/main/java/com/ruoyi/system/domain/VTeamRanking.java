package com.ruoyi.system.domain;

import java.math.BigDecimal;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * VIEW对象 v_team_ranking
 * 
 * @author ck
 * @date 2025-12-07
 */
public class VTeamRanking extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 球队ID */
    @Excel(name = "球队ID")
    private Long teamId;

    /** 球队名称 */
    @Excel(name = "球队名称")
    private String teamName;

    /** 球队Logo */
    @Excel(name = "球队Logo")
    private String logo;

    /** 当前积分 */
    @Excel(name = "当前积分")
    private Long currentPoints;

    /** 总比赛场次 */
    @Excel(name = "总比赛场次")
    private Long totalMatches;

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

    /** $column.columnComment */
    @Excel(name = "${comment}", readConverterExp = "$column.readConverterExp()")
    private Long goalDifference;

    /** $column.columnComment */
    @Excel(name = "${comment}", readConverterExp = "$column.readConverterExp()")
    private BigDecimal winPercentage;

    /** $column.columnComment */
    @Excel(name = "${comment}", readConverterExp = "$column.readConverterExp()")
    private String rankPosition;

    public void setTeamId(Long teamId) 
    {
        this.teamId = teamId;
    }

    public Long getTeamId() 
    {
        return teamId;
    }

    public void setTeamName(String teamName) 
    {
        this.teamName = teamName;
    }

    public String getTeamName() 
    {
        return teamName;
    }

    public void setLogo(String logo) 
    {
        this.logo = logo;
    }

    public String getLogo() 
    {
        return logo;
    }

    public void setCurrentPoints(Long currentPoints) 
    {
        this.currentPoints = currentPoints;
    }

    public Long getCurrentPoints() 
    {
        return currentPoints;
    }

    public void setTotalMatches(Long totalMatches) 
    {
        this.totalMatches = totalMatches;
    }

    public Long getTotalMatches() 
    {
        return totalMatches;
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

    public void setWinPercentage(BigDecimal winPercentage) 
    {
        this.winPercentage = winPercentage;
    }

    public BigDecimal getWinPercentage() 
    {
        return winPercentage;
    }

    public void setRankPosition(String rankPosition) 
    {
        this.rankPosition = rankPosition;
    }

    public String getRankPosition() 
    {
        return rankPosition;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("teamId", getTeamId())
            .append("teamName", getTeamName())
            .append("logo", getLogo())
            .append("currentPoints", getCurrentPoints())
            .append("totalMatches", getTotalMatches())
            .append("wins", getWins())
            .append("draws", getDraws())
            .append("losses", getLosses())
            .append("goalsFor", getGoalsFor())
            .append("goalsAgainst", getGoalsAgainst())
            .append("goalDifference", getGoalDifference())
            .append("winPercentage", getWinPercentage())
            .append("rankPosition", getRankPosition())
            .toString();
    }
}
