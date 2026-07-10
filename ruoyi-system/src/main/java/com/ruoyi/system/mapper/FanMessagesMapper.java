package com.ruoyi.system.mapper;

import java.util.List;
import com.ruoyi.system.domain.FanMessages;

/**
 * 球迷留言Mapper接口
 * 
 * @author ck
 * @date 2025-12-08
 */
public interface FanMessagesMapper 
{
    /**
     * 查询球迷留言
     * 
     * @param messageId 球迷留言主键
     * @return 球迷留言
     */
    public FanMessages selectFanMessagesByMessageId(Long messageId);

    /**
     * 查询球迷留言列表
     * 
     * @param fanMessages 球迷留言
     * @return 球迷留言集合
     */
    public List<FanMessages> selectFanMessagesList(FanMessages fanMessages);

    /**
     * 新增球迷留言
     * 
     * @param fanMessages 球迷留言
     * @return 结果
     */
    public int insertFanMessages(FanMessages fanMessages);

    /**
     * 修改球迷留言
     * 
     * @param fanMessages 球迷留言
     * @return 结果
     */
    public int updateFanMessages(FanMessages fanMessages);

    /**
     * 删除球迷留言
     * 
     * @param messageId 球迷留言主键
     * @return 结果
     */
    public int deleteFanMessagesByMessageId(Long messageId);

    /**
     * 批量删除球迷留言
     * 
     * @param messageIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteFanMessagesByMessageIds(Long[] messageIds);
}
