package com.ruoyi.system.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.FanMessagesMapper;
import com.ruoyi.system.domain.FanMessages;
import com.ruoyi.system.service.IFanMessagesService;

/**
 * 球迷留言Service业务层处理
 * 
 * @author ck
 * @date 2025-12-08
 */
@Service
public class FanMessagesServiceImpl implements IFanMessagesService 
{
    @Autowired
    private FanMessagesMapper fanMessagesMapper;

    /**
     * 查询球迷留言
     * 
     * @param messageId 球迷留言主键
     * @return 球迷留言
     */
    @Override
    public FanMessages selectFanMessagesByMessageId(Long messageId)
    {
        return fanMessagesMapper.selectFanMessagesByMessageId(messageId);
    }

    /**
     * 查询球迷留言列表
     * 
     * @param fanMessages 球迷留言
     * @return 球迷留言
     */
    @Override
    public List<FanMessages> selectFanMessagesList(FanMessages fanMessages)
    {
        return fanMessagesMapper.selectFanMessagesList(fanMessages);
    }

    /**
     * 新增球迷留言
     * 
     * @param fanMessages 球迷留言
     * @return 结果
     */
    @Override
    public int insertFanMessages(FanMessages fanMessages)
    {
        fanMessages.setCreateTime(DateUtils.getNowDate());
        return fanMessagesMapper.insertFanMessages(fanMessages);
    }

    /**
     * 修改球迷留言
     * 
     * @param fanMessages 球迷留言
     * @return 结果
     */
    @Override
    public int updateFanMessages(FanMessages fanMessages)
    {
        fanMessages.setUpdateTime(DateUtils.getNowDate());
        return fanMessagesMapper.updateFanMessages(fanMessages);
    }

    /**
     * 批量删除球迷留言
     * 
     * @param messageIds 需要删除的球迷留言主键
     * @return 结果
     */
    @Override
    public int deleteFanMessagesByMessageIds(Long[] messageIds)
    {
        return fanMessagesMapper.deleteFanMessagesByMessageIds(messageIds);
    }

    /**
     * 删除球迷留言信息
     * 
     * @param messageId 球迷留言主键
     * @return 结果
     */
    @Override
    public int deleteFanMessagesByMessageId(Long messageId)
    {
        return fanMessagesMapper.deleteFanMessagesByMessageId(messageId);
    }
}
