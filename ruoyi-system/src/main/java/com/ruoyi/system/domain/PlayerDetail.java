package com.ruoyi.system.domain;

import java.math.BigDecimal;
import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 球员详细信息对象 player_detail
 * 
 * @author ck
 * @date 2025-12-08
 */
public class PlayerDetail extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 球员ID */
    private Long playerId;

    /** 关联用户ID（sys_user.user_id） */
    @Excel(name = "关联用户ID", readConverterExp = "s=ys_user.user_id")
    private Long userId;

    /** 所属球队ID */
    @Excel(name = "所属球队ID")
    private Long teamId;

    /** 场上位置 */
    @Excel(name = "场上位置")
    private String position;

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

    /** 是否队长（0否 1是） */
    @Excel(name = "是否队长", readConverterExp = "0=否,1=是")
    private String isCaptain;

    /** 状态（0正常 1受伤 2停赛） */
    @Excel(name = "状态", readConverterExp = "0=正常,1=受伤,2=停赛")
    private String playingStatus;

    /** 合同开始日期 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "合同开始日期", width = 30, dateFormat = "yyyy-MM-dd")
    private Date contractStart;

    /** 合同结束日期 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "合同结束日期", width = 30, dateFormat = "yyyy-MM-dd")
    private Date contractEnd;

    /** 市场价值 */
    @Excel(name = "市场价值")
    private BigDecimal marketValue;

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

    public void setTeamId(Long teamId) 
    {
        this.teamId = teamId;
    }

    public Long getTeamId() 
    {
        return teamId;
    }

    public void setPosition(String position) 
    {
        this.position = position;
    }

    public String getPosition() 
    {
        return position;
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

    public void setIsCaptain(String isCaptain) 
    {
        this.isCaptain = isCaptain;
    }

    public String getIsCaptain() 
    {
        return isCaptain;
    }

    public void setPlayingStatus(String playingStatus) 
    {
        this.playingStatus = playingStatus;
    }

    public String getPlayingStatus() 
    {
        return playingStatus;
    }

    public void setContractStart(Date contractStart) 
    {
        this.contractStart = contractStart;
    }

    public Date getContractStart() 
    {
        return contractStart;
    }

    public void setContractEnd(Date contractEnd) 
    {
        this.contractEnd = contractEnd;
    }

    public Date getContractEnd() 
    {
        return contractEnd;
    }

    public void setMarketValue(BigDecimal marketValue) 
    {
        this.marketValue = marketValue;
    }

    public BigDecimal getMarketValue() 
    {
        return marketValue;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("playerId", getPlayerId())
            .append("userId", getUserId())
            .append("teamId", getTeamId())
            .append("position", getPosition())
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
            .append("isCaptain", getIsCaptain())
            .append("playingStatus", getPlayingStatus())
            .append("contractStart", getContractStart())
            .append("contractEnd", getContractEnd())
            .append("marketValue", getMarketValue())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .append("remark", getRemark())
            .toString();
    }
}
