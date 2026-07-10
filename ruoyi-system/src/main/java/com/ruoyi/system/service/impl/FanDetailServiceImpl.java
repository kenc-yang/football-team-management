package com.ruoyi.system.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.FanDetailMapper;
import com.ruoyi.system.domain.FanDetail;
import com.ruoyi.system.service.IFanDetailService;

/**
 * 球迷信息扩展Service业务层处理
 * 
 * @author ck
 * @date 2025-12-08
 */
@Service
public class FanDetailServiceImpl implements IFanDetailService 
{
    @Autowired
    private FanDetailMapper fanDetailMapper;

    /**
     * 查询球迷信息扩展
     * 
     * @param fanId 球迷信息扩展主键
     * @return 球迷信息扩展
     */
    @Override
    public FanDetail selectFanDetailByFanId(Long fanId)
    {
        return fanDetailMapper.selectFanDetailByFanId(fanId);
    }

    /**
     * 查询球迷信息扩展列表
     * 
     * @param fanDetail 球迷信息扩展
     * @return 球迷信息扩展
     */
    @Override
    public List<FanDetail> selectFanDetailList(FanDetail fanDetail)
    {
        return fanDetailMapper.selectFanDetailList(fanDetail);
    }

    /**
     * 新增球迷信息扩展
     * 
     * @param fanDetail 球迷信息扩展
     * @return 结果
     */
    @Override
    public int insertFanDetail(FanDetail fanDetail)
    {
        fanDetail.setCreateTime(DateUtils.getNowDate());
        return fanDetailMapper.insertFanDetail(fanDetail);
    }

    /**
     * 修改球迷信息扩展
     * 
     * @param fanDetail 球迷信息扩展
     * @return 结果
     */
    @Override
    public int updateFanDetail(FanDetail fanDetail)
    {
        fanDetail.setUpdateTime(DateUtils.getNowDate());
        return fanDetailMapper.updateFanDetail(fanDetail);
    }

    /**
     * 批量删除球迷信息扩展
     * 
     * @param fanIds 需要删除的球迷信息扩展主键
     * @return 结果
     */
    @Override
    public int deleteFanDetailByFanIds(Long[] fanIds)
    {
        return fanDetailMapper.deleteFanDetailByFanIds(fanIds);
    }

    /**
     * 删除球迷信息扩展信息
     * 
     * @param fanId 球迷信息扩展主键
     * @return 结果
     */
    @Override
    public int deleteFanDetailByFanId(Long fanId)
    {
        return fanDetailMapper.deleteFanDetailByFanId(fanId);
    }
}
