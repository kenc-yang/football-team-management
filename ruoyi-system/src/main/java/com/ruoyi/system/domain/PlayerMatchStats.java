package com.ruoyi.system.domain;

import java.math.BigDecimal;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 球员比赛数据对象 player_match_stats
 * 
 * @author ck
 * @date 2025-12-08
 */
public class PlayerMatchStats extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 统计ID */
    private Long statId;

    /** 比赛ID */
    @Excel(name = "比赛ID")
    private Long matchId;

    /** 球员ID */
    @Excel(name = "球员ID")
    private Long playerId;

    /** 球队ID */
    @Excel(name = "球队ID")
    private Long teamId;

    /** 是否首发（0否 1是） */
    @Excel(name = "是否首发", readConverterExp = "0=否,1=是")
    private String isStarting;

    /** 出场时间(分钟) */
    @Excel(name = "出场时间(分钟)")
    private Long playingTime;

    /** 进球数 */
    @Excel(name = "进球数")
    private Long goals;

    /** 助攻数 */
    @Excel(name = "助攻数")
    private Long assists;

    /** 射门次数 */
    @Excel(name = "射门次数")
    private Long shots;

    /** 射正次数 */
    @Excel(name = "射正次数")
    private Long shotsOnTarget;

    /** 传球次数 */
    @Excel(name = "传球次数")
    private Long passes;

    /** 成功传球次数 */
    @Excel(name = "成功传球次数")
    private Long successfulPasses;

    /** 控球时间(秒) */
    @Excel(name = "控球时间(秒)")
    private Long possessionTime;

    /** 抢断次数 */
    @Excel(name = "抢断次数")
    private Long tackles;

    /** 拦截次数 */
    @Excel(name = "拦截次数")
    private Long interceptions;

    /** 犯规次数 */
    @Excel(name = "犯规次数")
    private Long fouls;

    /** 黄牌数 */
    @Excel(name = "黄牌数")
    private Long yellowCards;

    /** 红牌数 */
    @Excel(name = "红牌数")
    private Long redCards;

    /** 扑救次数（守门员） */
    @Excel(name = "扑救次数", readConverterExp = "守=门员")
    private Long saves;

    /** 本场评分 */
    @Excel(name = "本场评分")
    private BigDecimal rating;

    public void setStatId(Long statId) 
    {
        this.statId = statId;
    }

    public Long getStatId() 
    {
        return statId;
    }

    public void setMatchId(Long matchId) 
    {
        this.matchId = matchId;
    }

    public Long getMatchId() 
    {
        return matchId;
    }

    public void setPlayerId(Long playerId) 
    {
        this.playerId = playerId;
    }

    public Long getPlayerId() 
    {
        return playerId;
    }

    public void setTeamId(Long teamId) 
    {
        this.teamId = teamId;
    }

    public Long getTeamId() 
    {
        return teamId;
    }

    public void setIsStarting(String isStarting) 
    {
        this.isStarting = isStarting;
    }

    public String getIsStarting() 
    {
        return isStarting;
    }

    public void setPlayingTime(Long playingTime) 
    {
        this.playingTime = playingTime;
    }

    public Long getPlayingTime() 
    {
        return playingTime;
    }

    public void setGoals(Long goals) 
    {
        this.goals = goals;
    }

    public Long getGoals() 
    {
        return goals;
    }

    public void setAssists(Long assists) 
    {
        this.assists = assists;
    }

    public Long getAssists() 
    {
        return assists;
    }

    public void setShots(Long shots) 
    {
        this.shots = shots;
    }

    public Long getShots() 
    {
        return shots;
    }

    public void setShotsOnTarget(Long shotsOnTarget) 
    {
        this.shotsOnTarget = shotsOnTarget;
    }

    public Long getShotsOnTarget() 
    {
        return shotsOnTarget;
    }

    public void setPasses(Long passes) 
    {
        this.passes = passes;
    }

    public Long getPasses() 
    {
        return passes;
    }

    public void setSuccessfulPasses(Long successfulPasses) 
    {
        this.successfulPasses = successfulPasses;
    }

    public Long getSuccessfulPasses() 
    {
        return successfulPasses;
    }

    public void setPossessionTime(Long possessionTime) 
    {
        this.possessionTime = possessionTime;
    }

    public Long getPossessionTime() 
    {
        return possessionTime;
    }

    public void setTackles(Long tackles) 
    {
        this.tackles = tackles;
    }

    public Long getTackles() 
    {
        return tackles;
    }

    public void setInterceptions(Long interceptions) 
    {
        this.interceptions = interceptions;
    }

    public Long getInterceptions() 
    {
        return interceptions;
    }

    public void setFouls(Long fouls) 
    {
        this.fouls = fouls;
    }

    public Long getFouls() 
    {
        return fouls;
    }

    public void setYellowCards(Long yellowCards) 
    {
        this.yellowCards = yellowCards;
    }

    public Long getYellowCards() 
    {
        return yellowCards;
    }

    public void setRedCards(Long redCards) 
    {
        this.redCards = redCards;
    }

    public Long getRedCards() 
    {
        return redCards;
    }

    public void setSaves(Long saves) 
    {
        this.saves = saves;
    }

    public Long getSaves() 
    {
        return saves;
    }

    public void setRating(BigDecimal rating) 
    {
        this.rating = rating;
    }

    public BigDecimal getRating() 
    {
        return rating;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("statId", getStatId())
            .append("matchId", getMatchId())
            .append("playerId", getPlayerId())
            .append("teamId", getTeamId())
            .append("isStarting", getIsStarting())
            .append("playingTime", getPlayingTime())
            .append("goals", getGoals())
            .append("assists", getAssists())
            .append("shots", getShots())
            .append("shotsOnTarget", getShotsOnTarget())
            .append("passes", getPasses())
            .append("successfulPasses", getSuccessfulPasses())
            .append("possessionTime", getPossessionTime())
            .append("tackles", getTackles())
            .append("interceptions", getInterceptions())
            .append("fouls", getFouls())
            .append("yellowCards", getYellowCards())
            .append("redCards", getRedCards())
            .append("saves", getSaves())
            .append("rating", getRating())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .toString();
    }
}
