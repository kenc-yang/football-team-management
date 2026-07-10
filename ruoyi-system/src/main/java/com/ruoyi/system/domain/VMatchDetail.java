package com.ruoyi.system.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * VIEW对象 v_match_detail
 * 
 * @author ck
 * @date 2025-12-07
 */
public class VMatchDetail extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 比赛ID */
    @Excel(name = "比赛ID")
    private Long matchId;

    /** 比赛日期 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "比赛日期", width = 30, dateFormat = "yyyy-MM-dd")
    private Date matchDate;

    /** 比赛时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "比赛时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date matchTime;

    /** 球队ID */
    @Excel(name = "球队ID")
    private Long homeTeamId;

    /** 球队名称 */
    @Excel(name = "球队名称")
    private String homeTeam;

    /** 球队Logo */
    @Excel(name = "球队Logo")
    private String homeTeamLogo;

    /** 球队ID */
    @Excel(name = "球队ID")
    private Long awayTeamId;

    /** 球队名称 */
    @Excel(name = "球队名称")
    private String awayTeam;

    /** 球队Logo */
    @Excel(name = "球队Logo")
    private String awayTeamLogo;

    /** 主队得分 */
    @Excel(name = "主队得分")
    private Long homeScore;

    /** 客队得分 */
    @Excel(name = "客队得分")
    private Long awayScore;

    /** 比赛结果（H主胜 D平局 A客胜） */
    @Excel(name = "比赛结果", readConverterExp = "H=主胜,D=平局,A=客胜")
    private String result;

    /** 比赛场馆 */
    @Excel(name = "比赛场馆")
    private String stadium;

    /** 赛事类型（联赛、杯赛等） */
    @Excel(name = "赛事类型", readConverterExp = "联=赛、杯赛等")
    private String competitionType;

    /** 轮次 */
    @Excel(name = "轮次")
    private Long roundNumber;

    /** 观众人数 */
    @Excel(name = "观众人数")
    private Long attendance;

    /** 天气 */
    @Excel(name = "天气")
    private String weather;

    /** 裁判 */
    @Excel(name = "裁判")
    private String referee;

    /** 状态（0未开始 1进行中 2已结束 3取消） */
    @Excel(name = "状态", readConverterExp = "0=未开始,1=进行中,2=已结束,3=取消")
    private String matchStatus;

    public void setMatchId(Long matchId) 
    {
        this.matchId = matchId;
    }

    public Long getMatchId() 
    {
        return matchId;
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

    public void setHomeTeamId(Long homeTeamId) 
    {
        this.homeTeamId = homeTeamId;
    }

    public Long getHomeTeamId() 
    {
        return homeTeamId;
    }

    public void setHomeTeam(String homeTeam) 
    {
        this.homeTeam = homeTeam;
    }

    public String getHomeTeam() 
    {
        return homeTeam;
    }

    public void setHomeTeamLogo(String homeTeamLogo) 
    {
        this.homeTeamLogo = homeTeamLogo;
    }

    public String getHomeTeamLogo() 
    {
        return homeTeamLogo;
    }

    public void setAwayTeamId(Long awayTeamId) 
    {
        this.awayTeamId = awayTeamId;
    }

    public Long getAwayTeamId() 
    {
        return awayTeamId;
    }

    public void setAwayTeam(String awayTeam) 
    {
        this.awayTeam = awayTeam;
    }

    public String getAwayTeam() 
    {
        return awayTeam;
    }

    public void setAwayTeamLogo(String awayTeamLogo) 
    {
        this.awayTeamLogo = awayTeamLogo;
    }

    public String getAwayTeamLogo() 
    {
        return awayTeamLogo;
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

    public void setResult(String result) 
    {
        this.result = result;
    }

    public String getResult() 
    {
        return result;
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

    public void setAttendance(Long attendance) 
    {
        this.attendance = attendance;
    }

    public Long getAttendance() 
    {
        return attendance;
    }

    public void setWeather(String weather) 
    {
        this.weather = weather;
    }

    public String getWeather() 
    {
        return weather;
    }

    public void setReferee(String referee) 
    {
        this.referee = referee;
    }

    public String getReferee() 
    {
        return referee;
    }

    public void setMatchStatus(String matchStatus) 
    {
        this.matchStatus = matchStatus;
    }

    public String getMatchStatus() 
    {
        return matchStatus;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("matchId", getMatchId())
            .append("matchDate", getMatchDate())
            .append("matchTime", getMatchTime())
            .append("homeTeamId", getHomeTeamId())
            .append("homeTeam", getHomeTeam())
            .append("homeTeamLogo", getHomeTeamLogo())
            .append("awayTeamId", getAwayTeamId())
            .append("awayTeam", getAwayTeam())
            .append("awayTeamLogo", getAwayTeamLogo())
            .append("homeScore", getHomeScore())
            .append("awayScore", getAwayScore())
            .append("result", getResult())
            .append("stadium", getStadium())
            .append("competitionType", getCompetitionType())
            .append("roundNumber", getRoundNumber())
            .append("attendance", getAttendance())
            .append("weather", getWeather())
            .append("referee", getReferee())
            .append("matchStatus", getMatchStatus())
            .toString();
    }
}
