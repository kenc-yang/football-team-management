package com.ruoyi.system.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 球迷信息扩展对象 fan_detail
 * 
 * @author ck
 * @date 2025-12-08
 */
public class FanDetail extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 球迷ID */
    private Long fanId;

    /** 关联用户ID（sys_user.user_id） */
    @Excel(name = "关联用户ID", readConverterExp = "s=ys_user.user_id")
    private Long userId;

    /** 喜爱球队ID */
    @Excel(name = "喜爱球队ID")
    private Long favoriteTeamId;

    /** 喜爱球员ID */
    @Excel(name = "喜爱球员ID")
    private Long favoritePlayerId;

    /** 加入日期 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "加入日期", width = 30, dateFormat = "yyyy-MM-dd")
    private Date joinDate;

    /** 会员等级 */
    @Excel(name = "会员等级")
    private String membershipLevel;

    /** 总留言数 */
    @Excel(name = "总留言数")
    private Long totalMessages;

    /** 总点赞数 */
    @Excel(name = "总点赞数")
    private Long totalLikes;

    public void setFanId(Long fanId) 
    {
        this.fanId = fanId;
    }

    public Long getFanId() 
    {
        return fanId;
    }

    public void setUserId(Long userId) 
    {
        this.userId = userId;
    }

    public Long getUserId() 
    {
        return userId;
    }

    public void setFavoriteTeamId(Long favoriteTeamId) 
    {
        this.favoriteTeamId = favoriteTeamId;
    }

    public Long getFavoriteTeamId() 
    {
        return favoriteTeamId;
    }

    public void setFavoritePlayerId(Long favoritePlayerId) 
    {
        this.favoritePlayerId = favoritePlayerId;
    }

    public Long getFavoritePlayerId() 
    {
        return favoritePlayerId;
    }

    public void setJoinDate(Date joinDate) 
    {
        this.joinDate = joinDate;
    }

    public Date getJoinDate() 
    {
        return joinDate;
    }

    public void setMembershipLevel(String membershipLevel) 
    {
        this.membershipLevel = membershipLevel;
    }

    public String getMembershipLevel() 
    {
        return membershipLevel;
    }

    public void setTotalMessages(Long totalMessages) 
    {
        this.totalMessages = totalMessages;
    }

    public Long getTotalMessages() 
    {
        return totalMessages;
    }

    public void setTotalLikes(Long totalLikes) 
    {
        this.totalLikes = totalLikes;
    }

    public Long getTotalLikes() 
    {
        return totalLikes;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("fanId", getFanId())
            .append("userId", getUserId())
            .append("favoriteTeamId", getFavoriteTeamId())
            .append("favoritePlayerId", getFavoritePlayerId())
            .append("joinDate", getJoinDate())
            .append("membershipLevel", getMembershipLevel())
            .append("totalMessages", getTotalMessages())
            .append("totalLikes", getTotalLikes())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .append("remark", getRemark())
            .toString();
    }
}
