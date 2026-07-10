package com.ruoyi.system.domain;

import java.math.BigDecimal;
import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 转会记录对象 transfer_record
 * 
 * @author ck
 * @date 2025-12-08
 */
public class TransferRecord extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 转会ID */
    private Long transferId;

    /** 球员ID */
    @Excel(name = "球员ID")
    private Long playerId;

    /** 原球队ID */
    @Excel(name = "原球队ID")
    private Long fromTeamId;

    /** 新球队ID */
    @Excel(name = "新球队ID")
    private Long toTeamId;

    /** 转会日期 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "转会日期", width = 30, dateFormat = "yyyy-MM-dd")
    private Date transferDate;

    /** 转会费 */
    @Excel(name = "转会费")
    private BigDecimal transferFee;

    /** 合同年限 */
    @Excel(name = "合同年限")
    private Long contractYears;

    /** 转会类型（永久、租借） */
    @Excel(name = "转会类型", readConverterExp = "永=久、租借")
    private String transferType;

    /** 状态（0进行中 1完成 2取消） */
    @Excel(name = "状态", readConverterExp = "0=进行中,1=完成,2=取消")
    private String status;

    public void setTransferId(Long transferId) 
    {
        this.transferId = transferId;
    }

    public Long getTransferId() 
    {
        return transferId;
    }

    public void setPlayerId(Long playerId) 
    {
        this.playerId = playerId;
    }

    public Long getPlayerId() 
    {
        return playerId;
    }

    public void setFromTeamId(Long fromTeamId) 
    {
        this.fromTeamId = fromTeamId;
    }

    public Long getFromTeamId() 
    {
        return fromTeamId;
    }

    public void setToTeamId(Long toTeamId) 
    {
        this.toTeamId = toTeamId;
    }

    public Long getToTeamId() 
    {
        return toTeamId;
    }

    public void setTransferDate(Date transferDate) 
    {
        this.transferDate = transferDate;
    }

    public Date getTransferDate() 
    {
        return transferDate;
    }

    public void setTransferFee(BigDecimal transferFee) 
    {
        this.transferFee = transferFee;
    }

    public BigDecimal getTransferFee() 
    {
        return transferFee;
    }

    public void setContractYears(Long contractYears) 
    {
        this.contractYears = contractYears;
    }

    public Long getContractYears() 
    {
        return contractYears;
    }

    public void setTransferType(String transferType) 
    {
        this.transferType = transferType;
    }

    public String getTransferType() 
    {
        return transferType;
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
            .append("transferId", getTransferId())
            .append("playerId", getPlayerId())
            .append("fromTeamId", getFromTeamId())
            .append("toTeamId", getToTeamId())
            .append("transferDate", getTransferDate())
            .append("transferFee", getTransferFee())
            .append("contractYears", getContractYears())
            .append("transferType", getTransferType())
            .append("status", getStatus())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .append("remark", getRemark())
            .toString();
    }
}
