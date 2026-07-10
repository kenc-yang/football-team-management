package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.TransferRecord;

/**
 * 转会记录Service接口
 * 
 * @author ck
 * @date 2025-12-08
 */
public interface ITransferRecordService 
{
    /**
     * 查询转会记录
     * 
     * @param transferId 转会记录主键
     * @return 转会记录
     */
    public TransferRecord selectTransferRecordByTransferId(Long transferId);

    /**
     * 查询转会记录列表
     * 
     * @param transferRecord 转会记录
     * @return 转会记录集合
     */
    public List<TransferRecord> selectTransferRecordList(TransferRecord transferRecord);

    /**
     * 新增转会记录
     * 
     * @param transferRecord 转会记录
     * @return 结果
     */
    public int insertTransferRecord(TransferRecord transferRecord);

    /**
     * 修改转会记录
     * 
     * @param transferRecord 转会记录
     * @return 结果
     */
    public int updateTransferRecord(TransferRecord transferRecord);

    /**
     * 批量删除转会记录
     * 
     * @param transferIds 需要删除的转会记录主键集合
     * @return 结果
     */
    public int deleteTransferRecordByTransferIds(Long[] transferIds);

    /**
     * 删除转会记录信息
     * 
     * @param transferId 转会记录主键
     * @return 结果
     */
    public int deleteTransferRecordByTransferId(Long transferId);
}
