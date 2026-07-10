package com.ruoyi.system.mapper;

import java.util.List;
import com.ruoyi.system.domain.VFanMessagesDetail;

/**
 * VIEWMapper接口
 * 
 * @author ck
 * @date 2025-12-07
 */
public interface VFanMessagesDetailMapper 
{
    /**
     * 查询VIEW
     * 
     * @param messageId VIEW主键
     * @return VIEW
     */
    public VFanMessagesDetail selectVFanMessagesDetailByMessageId(Long messageId);

    /**
     * 查询VIEW列表
     * 
     * @param vFanMessagesDetail VIEW
     * @return VIEW集合
     */
    public List<VFanMessagesDetail> selectVFanMessagesDetailList(VFanMessagesDetail vFanMessagesDetail);

    /**
     * 新增VIEW
     * 
     * @param vFanMessagesDetail VIEW
     * @return 结果
     */
    public int insertVFanMessagesDetail(VFanMessagesDetail vFanMessagesDetail);

    /**
     * 修改VIEW
     * 
     * @param vFanMessagesDetail VIEW
     * @return 结果
     */
    public int updateVFanMessagesDetail(VFanMessagesDetail vFanMessagesDetail);

    /**
     * 删除VIEW
     * 
     * @param messageId VIEW主键
     * @return 结果
     */
    public int deleteVFanMessagesDetailByMessageId(Long messageId);

    /**
     * 批量删除VIEW
     * 
     * @param messageIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteVFanMessagesDetailByMessageIds(Long[] messageIds);
}
