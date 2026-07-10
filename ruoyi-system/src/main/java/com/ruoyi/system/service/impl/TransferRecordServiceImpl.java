package com.ruoyi.system.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.TransferRecordMapper;
import com.ruoyi.system.domain.TransferRecord;
import com.ruoyi.system.service.ITransferRecordService;

/**
 * 转会记录Service业务层处理
 * 
 * @author ck
 * @date 2025-12-08
 */
@Service
public class TransferRecordServiceImpl implements ITransferRecordService 
{
    @Autowired
    private TransferRecordMapper transferRecordMapper;

    /**
     * 查询转会记录
     * 
     * @param transferId 转会记录主键
     * @return 转会记录
     */
    @Override
    public TransferRecord selectTransferRecordByTransferId(Long transferId)
    {
        return transferRecordMapper.selectTransferRecordByTransferId(transferId);
    }

    /**
     * 查询转会记录列表
     * 
     * @param transferRecord 转会记录
     * @return 转会记录
     */
    @Override
    public List<TransferRecord> selectTransferRecordList(TransferRecord transferRecord)
    {
        return transferRecordMapper.selectTransferRecordList(transferRecord);
    }

    /**
     * 新增转会记录
     * 
     * @param transferRecord 转会记录
     * @return 结果
     */
    @Override
    public int insertTransferRecord(TransferRecord transferRecord)
    {
        transferRecord.setCreateTime(DateUtils.getNowDate());
        return transferRecordMapper.insertTransferRecord(transferRecord);
    }

    /**
     * 修改转会记录
     * 
     * @param transferRecord 转会记录
     * @return 结果
     */
    @Override
    public int updateTransferRecord(TransferRecord transferRecord)
    {
        transferRecord.setUpdateTime(DateUtils.getNowDate());
        return transferRecordMapper.updateTransferRecord(transferRecord);
    }

    /**
     * 批量删除转会记录
     * 
     * @param transferIds 需要删除的转会记录主键
     * @return 结果
     */
    @Override
    public int deleteTransferRecordByTransferIds(Long[] transferIds)
    {
        return transferRecordMapper.deleteTransferRecordByTransferIds(transferIds);
    }

    /**
     * 删除转会记录信息
     * 
     * @param transferId 转会记录主键
     * @return 结果
     */
    @Override
    public int deleteTransferRecordByTransferId(Long transferId)
    {
        return transferRecordMapper.deleteTransferRecordByTransferId(transferId);
    }
}
