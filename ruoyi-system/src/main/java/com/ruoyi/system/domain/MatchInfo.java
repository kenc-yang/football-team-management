package com.ruoyi.system.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 比赛信息对象 match_info
 * 
 * @author ck
 * @date 2025-12-08
 */
public class MatchInfo extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 比赛ID */
    private Long matchId;

    /** 比赛编号 */
    @Excel(name = "比赛编号")
    private String matchCode;

    /** 主队ID */
    @Excel(name = "主队ID")
    private Long homeTeamId;

    /** 客队ID */
    @Excel(name = "客队ID")
    private Long awayTeamId;

    /** 比赛日期 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "比赛日期", width = 30, dateFormat = "yyyy-MM-dd")
    private Date matchDate;

    /** 比赛时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "比赛时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date matchTime;

    /** 比赛场馆 */
    @Excel(name = "比赛场馆")
    private String stadium;

    /** 赛事类型（联赛、杯赛等） */
    @Excel(name = "赛事类型", readConverterExp = "联=赛、杯赛等")
    private String competitionType;

    /** 轮次 */
    @Excel(name = "轮次")
    private Long roundNumber;

    /** 主队得分 */
    @Excel(name = "主队得分")
    private Long homeScore;

    /** 客队得分 */
    @Excel(name = "客队得分")
    private Long awayScore;

    /** 主队获得积分 */
    @Excel(name = "主队获得积分")
    private Long homePoints;

    /** 客队获得积分 */
    @Excel(name = "客队获得积分")
    private Long awayPoints;

    /** 比赛结果（H主胜 D平局 A客胜） */
    @Excel(name = "比赛结果", readConverterExp = "H=主胜,D=平局,A=客胜")
    private String result;

    /** 状态（0未开始 1进行中 2已结束 3取消） */
    @Excel(name = "状态", readConverterExp = "0=未开始,1=进行中,2=已结束,3=取消")
    private String matchStatus;

    /** 观众人数 */
    @Excel(name = "观众人数")
    private Long attendance;

    /** 裁判 */
    @Excel(name = "裁判")
    private String referee;

    /** 天气 */
    @Excel(name = "天气")
    private String weather;

    public void setMatchId(Long matchId) 
    {
        this.matchId = matchId;
    }

    public Long getMatchId() 
    {
        return matchId;
    }

    public void setMatchCode(String matchCode) 
    {
        this.matchCode = matchCode;
    }

    public String getMatchCode() 
    {
        return matchCode;
    }

    public void setHomeTeamId(Long homeTeamId) 
    {
        this.homeTeamId = homeTeamId;
    }

    public Long getHomeTeamId() 
    {
        return homeTeamId;
    }

    public void setAwayTeamId(Long awayTeamId) 
    {
        this.awayTeamId = awayTeamId;
    }

    public Long getAwayTeamId() 
    {
        return awayTeamId;
    }

    public void setMatchDate(Date matchDate) 
    {
        this.matchDate = matchDate;
    }

    public Date getMatchDate() 
    {
        return matchDate;
    }

    public void setMatchTime(Date matchTime) 
    {
        this.matchTime = matchTime;
    }

    public Date getMatchTime() 
    {
        return matchTime;
    }

    public void setStadium(String stadium) 
    {
        this.stadium = stadium;
    }

    public String getStadium() 
    {
        return stadium;
    }

    public void setCompetitionType(String competitionType) 
    {
        this.competitionType = competitionType;
    }

    public String getCompetitionType() 
    {
        return competitionType;
    }

    public void setRoundNumber(Long roundNumber) 
    {
        this.roundNumber = roundNumber;
    }

    public Long getRoundNumber() 
    {
        return roundNumber;
    }

    public void setHomeScore(Long homeScore) 
    {
        this.homeScore = homeScore;
    }

    public Long getHomeScore() 
    {
        return homeScore;
    }

    public void setAwayScore(Long awayScore) 
    {
        this.awayScore = awayScore;
    }

    public Long getAwayScore() 
    {
        return awayScore;
    }

    public void setHomePoints(Long homePoints) 
    {
        this.homePoints = homePoints;
    }

    public Long getHomePoints() 
    {
        return homePoints;
    }

    public void setAwayPoints(Long awayPoints) 
    {
        this.awayPoints = awayPoints;
    }

    public Long getAwayPoints() 
    {
        return awayPoints;
    }

    public void setResult(String result) 
    {
        this.result = result;
    }

    public String getResult() 
    {
        return result;
    }

    public void setMatchStatus(String matchStatus) 
    {
        this.matchStatus = matchStatus;
    }

    public String getMatchStatus() 
    {
        return matchStatus;
    }

    public void setAttendance(Long attendance) 
    {
        this.attendance = attendance;
    }

    public Long getAttendance() 
    {
        return attendance;
    }

    public void setReferee(String referee) 
    {
        this.referee = referee;
    }

    public String getReferee() 
    {
        return referee;
    }

    public void setWeather(String weather) 
    {
        this.weather = weather;
    }

    public String getWeather() 
    {
        return weather;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("matchId", getMatchId())
            .append("matchCode", getMatchCode())
            .append("homeTeamId", getHomeTeamId())
            .append("awayTeamId", getAwayTeamId())
            .append("matchDate", getMatchDate())
            .append("matchTime", getMatchTime())
            .append("stadium", getStadium())
            .append("competitionType", getCompetitionType())
            .append("roundNumber", getRoundNumber())
            .append("homeScore", getHomeScore())
            .append("awayScore", getAwayScore())
            .append("homePoints", getHomePoints())
            .append("awayPoints", getAwayPoints())
            .append("result", getResult())
            .append("matchStatus", getMatchStatus())
            .append("attendance", getAttendance())
            .append("referee", getReferee())
            .append("weather", getWeather())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .append("remark", getRemark())
            .toString();
    }
}
