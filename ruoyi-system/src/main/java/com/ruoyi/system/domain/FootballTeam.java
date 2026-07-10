package com.ruoyi.system.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 球队信息对象 football_team
 * 
 * @author ck
 * @date 2025-12-08
 */
public class FootballTeam extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 球队ID */
    private Long teamId;

    /** 球队名称 */
    @Excel(name = "球队名称")
    private String teamName;

    /** 球队代码 */
    @Excel(name = "球队代码")
    private String teamCode;

    /** 球队Logo */
    @Excel(name = "球队Logo")
    private String logo;

    /** 成立日期 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "成立日期", width = 30, dateFormat = "yyyy-MM-dd")
    private Date foundedDate;

    /** 主场 */
    @Excel(name = "主场")
    private String homeStadium;

    /** 所在城市 */
    @Excel(name = "所在城市")
    private String city;

    /** 主教练 */
    @Excel(name = "主教练")
    private String coach;

    /** 球队管理员ID（关联sys_user.user_id） */
    @Excel(name = "球队管理员ID", readConverterExp = "关=联sys_user.user_id")
    private Long managerId;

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

    /** 当前积分 */
    @Excel(name = "当前积分")
    private Long currentPoints;

    /** 状态（0正常 1停用） */
    @Excel(name = "状态", readConverterExp = "0=正常,1=停用")
    private String status;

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

    public void setTeamCode(String teamCode) 
    {
        this.teamCode = teamCode;
    }

    public String getTeamCode() 
    {
        return teamCode;
    }

    public void setLogo(String logo) 
    {
        this.logo = logo;
    }

    public String getLogo() 
    {
        return logo;
    }

    public void setFoundedDate(Date foundedDate) 
    {
        this.foundedDate = foundedDate;
    }

    public Date getFoundedDate() 
    {
        return foundedDate;
    }

    public void setHomeStadium(String homeStadium) 
    {
        this.homeStadium = homeStadium;
    }

    public String getHomeStadium() 
    {
        return homeStadium;
    }

    public void setCity(String city) 
    {
        this.city = city;
    }

    public String getCity() 
    {
        return city;
    }

    public void setCoach(String coach) 
    {
        this.coach = coach;
    }

    public String getCoach() 
    {
        return coach;
    }

    public void setManagerId(Long managerId) 
    {
        this.managerId = managerId;
    }

    public Long getManagerId() 
    {
        return managerId;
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

    public void setCurrentPoints(Long currentPoints) 
    {
        this.currentPoints = currentPoints;
    }

    public Long getCurrentPoints() 
    {
        return currentPoints;
    }

    public void setStatus(String status) 
    {
        this.status = status;
    }

    public String getStatus() 
    {
        return status;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("teamId", getTeamId())
            .append("teamName", getTeamName())
            .append("teamCode", getTeamCode())
            .append("logo", getLogo())
            .append("foundedDate", getFoundedDate())
            .append("homeStadium", getHomeStadium())
            .append("city", getCity())
            .append("coach", getCoach())
            .append("managerId", getManagerId())
            .append("totalMatches", getTotalMatches())
            .append("wins", getWins())
            .append("draws", getDraws())
            .append("losses", getLosses())
            .append("goalsFor", getGoalsFor())
            .append("goalsAgainst", getGoalsAgainst())
            .append("currentPoints", getCurrentPoints())
            .append("status", getStatus())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .append("remark", getRemark())
            .toString();
    }
}
