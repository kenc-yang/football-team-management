package com.ruoyi.system.domain;

import java.math.BigDecimal;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * VIEW对象 v_player_stats
 * 
 * @author ck
 * @date 2025-12-07
 */
public class VPlayerStats extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 球员ID */
    @Excel(name = "球员ID")
    private Long playerId;

    /** 用户ID */
    @Excel(name = "用户ID")
    private Long userId;

    /** 用户账号 */
    @Excel(name = "用户账号")
    private String userName;

    /** 用户昵称 */
    @Excel(name = "用户昵称")
    private String nickName;

    /** 手机号码 */
    @Excel(name = "手机号码")
    private String phonenumber;

    /** 用户邮箱 */
    @Excel(name = "用户邮箱")
    private String email;

    /** 用户性别（0男 1女 2未知） */
    @Excel(name = "用户性别", readConverterExp = "0=男,1=女,2=未知")
    private String sex;

    /** 球队名称 */
    @Excel(name = "球队名称")
    private String teamName;

    /** 身高(cm) */
    @Excel(name = "身高(cm)")
    private BigDecimal height;

    /** 体重(kg) */
    @Excel(name = "体重(kg)")
    private BigDecimal weight;

    /** 国籍 */
    @Excel(name = "国籍")
    private String nationality;

    /** 惯用脚（L左脚 R右脚 B双脚） */
    @Excel(name = "惯用脚", readConverterExp = "L=左脚,R=右脚,B=双脚")
    private String preferredFoot;

    /** 总进球数 */
    @Excel(name = "总进球数")
    private Long totalGoals;

    /** 总助攻数 */
    @Excel(name = "总助攻数")
    private Long totalAssists;

    /** 总黄牌数 */
    @Excel(name = "总黄牌数")
    private Long totalYellowCards;

    /** 总红牌数 */
    @Excel(name = "总红牌数")
    private Long totalRedCards;

    /** 总出场时间(分钟) */
    @Excel(name = "总出场时间(分钟)")
    private Long totalPlayingTime;

    /** 平均评分 */
    @Excel(name = "平均评分")
    private BigDecimal avgRating;

    /** 照片URL */
    @Excel(name = "照片URL")
    private String photoUrl;

    /** 状态（0正常 1受伤 2停赛） */
    @Excel(name = "状态", readConverterExp = "0=正常,1=受伤,2=停赛")
    private String playingStatus;

    /** $column.columnComment */
    @Excel(name = "${comment}", readConverterExp = "$column.readConverterExp()")
    private Long totalMatches;

    /** $column.columnComment */
    @Excel(name = "${comment}", readConverterExp = "$column.readConverterExp()")
    private Long startingMatches;

    /** $column.columnComment */
    @Excel(name = "${comment}", readConverterExp = "$column.readConverterExp()")
    private BigDecimal avgMatchRating;

    public void setPlayerId(Long playerId) 
    {
        this.playerId = playerId;
    }

    public Long getPlayerId() 
    {
        return playerId;
    }

    public void setUserId(Long userId) 
    {
        this.userId = userId;
    }

    public Long getUserId() 
    {
        return userId;
    }

    public void setUserName(String userName) 
    {
        this.userName = userName;
    }

    public String getUserName() 
    {
        return userName;
    }

    public void setNickName(String nickName) 
    {
        this.nickName = nickName;
    }

    public String getNickName() 
    {
        return nickName;
    }

    public void setPhonenumber(String phonenumber) 
    {
        this.phonenumber = phonenumber;
    }

    public String getPhonenumber() 
    {
        return phonenumber;
    }

    public void setEmail(String email) 
    {
        this.email = email;
    }

    public String getEmail() 
    {
        return email;
    }

    public void setSex(String sex) 
    {
        this.sex = sex;
    }

    public String getSex() 
    {
        return sex;
    }

    public void setTeamName(String teamName) 
    {
        this.teamName = teamName;
    }

    public String getTeamName() 
    {
        return teamName;
    }

    public void setHeight(BigDecimal height) 
    {
        this.height = height;
    }

    public BigDecimal getHeight() 
    {
        return height;
    }

    public void setWeight(BigDecimal weight) 
    {
        this.weight = weight;
    }

    public BigDecimal getWeight() 
    {
        return weight;
    }

    public void setNationality(String nationality) 
    {
        this.nationality = nationality;
    }

    public String getNationality() 
    {
        return nationality;
    }

    public void setPreferredFoot(String preferredFoot) 
    {
        this.preferredFoot = preferredFoot;
    }

    public String getPreferredFoot() 
    {
        return preferredFoot;
    }

    public void setTotalGoals(Long totalGoals) 
    {
        this.totalGoals = totalGoals;
    }

    public Long getTotalGoals() 
    {
        return totalGoals;
    }

    public void setTotalAssists(Long totalAssists) 
    {
        this.totalAssists = totalAssists;
    }

    public Long getTotalAssists() 
    {
        return totalAssists;
    }

    public void setTotalYellowCards(Long totalYellowCards) 
    {
        this.totalYellowCards = totalYellowCards;
    }

    public Long getTotalYellowCards() 
    {
        return totalYellowCards;
    }

    public void setTotalRedCards(Long totalRedCards) 
    {
        this.totalRedCards = totalRedCards;
    }

    public Long getTotalRedCards() 
    {
        return totalRedCards;
    }

    public void setTotalPlayingTime(Long totalPlayingTime) 
    {
        this.totalPlayingTime = totalPlayingTime;
    }

    public Long getTotalPlayingTime() 
    {
        return totalPlayingTime;
    }

    public void setAvgRating(BigDecimal avgRating) 
    {
        this.avgRating = avgRating;
    }

    public BigDecimal getAvgRating() 
    {
        return avgRating;
    }

    public void setPhotoUrl(String photoUrl) 
    {
        this.photoUrl = photoUrl;
    }

    public String getPhotoUrl() 
    {
        return photoUrl;
    }

    public void setPlayingStatus(String playingStatus) 
    {
        this.playingStatus = playingStatus;
    }

    public String getPlayingStatus() 
    {
        return playingStatus;
    }

    public void setTotalMatches(Long totalMatches) 
    {
        this.totalMatches = totalMatches;
    }

    public Long getTotalMatches() 
    {
        return totalMatches;
    }

    public void setStartingMatches(Long startingMatches) 
    {
        this.startingMatches = startingMatches;
    }

    public Long getStartingMatches() 
    {
        return startingMatches;
    }

    public void setAvgMatchRating(BigDecimal avgMatchRating) 
    {
        this.avgMatchRating = avgMatchRating;
    }

    public BigDecimal getAvgMatchRating() 
    {
        return avgMatchRating;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("playerId", getPlayerId())
            .append("userId", getUserId())
            .append("userName", getUserName())
            .append("nickName", getNickName())
            .append("phonenumber", getPhonenumber())
            .append("email", getEmail())
            .append("sex", getSex())
            .append("teamName", getTeamName())
            .append("height", getHeight())
            .append("weight", getWeight())
            .append("nationality", getNationality())
            .append("preferredFoot", getPreferredFoot())
            .append("totalGoals", getTotalGoals())
            .append("totalAssists", getTotalAssists())
            .append("totalYellowCards", getTotalYellowCards())
            .append("totalRedCards", getTotalRedCards())
            .append("totalPlayingTime", getTotalPlayingTime())
            .append("avgRating", getAvgRating())
            .append("photoUrl", getPhotoUrl())
            .append("playingStatus", getPlayingStatus())
            .append("totalMatches", getTotalMatches())
            .append("startingMatches", getStartingMatches())
            .append("avgMatchRating", getAvgMatchRating())
            .toString();
    }
}
