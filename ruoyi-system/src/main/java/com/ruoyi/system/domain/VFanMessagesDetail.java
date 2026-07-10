package com.ruoyi.system.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * VIEW对象 v_fan_messages_detail
 * 
 * @author ck
 * @date 2025-12-07
 */
public class VFanMessagesDetail extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 留言ID */
    @Excel(name = "留言ID")
    private Long messageId;

    /** 球迷用户ID（fan_detail.fan_id） */
    @Excel(name = "球迷用户ID", readConverterExp = "f=an_detail.fan_id")
    private Long fanId;

    /** 用户昵称 */
    @Excel(name = "用户昵称")
    private String fanName;

    /** 球员ID */
    @Excel(name = "球员ID")
    private Long playerId;

    /** 用户昵称 */
    @Excel(name = "用户昵称")
    private String playerName;

    /** 球队名称 */
    @Excel(name = "球队名称")
    private String teamName;

    /** 留言内容 */
    @Excel(name = "留言内容")
    private String messageContent;

    /** 留言时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "留言时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date messageTime;

    /** 回复内容 */
    @Excel(name = "回复内容")
    private String replyContent;

    /** 回复时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "回复时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date replyTime;

    /** 状态（0未回复 1已回复 2已删除） */
    @Excel(name = "状态", readConverterExp = "0=未回复,1=已回复,2=已删除")
    private String status;

    /** 是否公开（0私密 1公开） */
    @Excel(name = "是否公开", readConverterExp = "0=私密,1=公开")
    private String isPublic;

    /** $column.columnComment */
    @Excel(name = "${comment}", readConverterExp = "$column.readConverterExp()")
    private String replyStatus;

    public void setMessageId(Long messageId) 
    {
        this.messageId = messageId;
    }

    public Long getMessageId() 
    {
        return messageId;
    }

    public void setFanId(Long fanId) 
    {
        this.fanId = fanId;
    }

    public Long getFanId() 
    {
        return fanId;
    }

    public void setFanName(String fanName) 
    {
        this.fanName = fanName;
    }

    public String getFanName() 
    {
        return fanName;
    }

    public void setPlayerId(Long playerId) 
    {
        this.playerId = playerId;
    }

    public Long getPlayerId() 
    {
        return playerId;
    }

    public void setPlayerName(String playerName) 
    {
        this.playerName = playerName;
    }

    public String getPlayerName() 
    {
        return playerName;
    }

    public void setTeamName(String teamName) 
    {
        this.teamName = teamName;
    }

    public String getTeamName() 
    {
        return teamName;
    }

    public void setMessageContent(String messageContent) 
    {
        this.messageContent = messageContent;
    }

    public String getMessageContent() 
    {
        return messageContent;
    }

    public void setMessageTime(Date messageTime) 
    {
        this.messageTime = messageTime;
    }

    public Date getMessageTime() 
    {
        return messageTime;
    }

    public void setReplyContent(String replyContent) 
    {
        this.replyContent = replyContent;
    }

    public String getReplyContent() 
    {
        return replyContent;
    }

    public void setReplyTime(Date replyTime) 
    {
        this.replyTime = replyTime;
    }

    public Date getReplyTime() 
    {
        return replyTime;
    }

    public void setStatus(String status) 
    {
        this.status = status;
    }

    public String getStatus() 
    {
        return status;
    }

    public void setIsPublic(String isPublic) 
    {
        this.isPublic = isPublic;
    }

    public String getIsPublic() 
    {
        return isPublic;
    }

    public void setReplyStatus(String replyStatus) 
    {
        this.replyStatus = replyStatus;
    }

    public String getReplyStatus() 
    {
        return replyStatus;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("messageId", getMessageId())
            .append("fanId", getFanId())
            .append("fanName", getFanName())
            .append("playerId", getPlayerId())
            .append("playerName", getPlayerName())
            .append("teamName", getTeamName())
            .append("messageContent", getMessageContent())
            .append("messageTime", getMessageTime())
            .append("replyContent", getReplyContent())
            .append("replyTime", getReplyTime())
            .append("status", getStatus())
            .append("isPublic", getIsPublic())
            .append("replyStatus", getReplyStatus())
            .toString();
    }
}
