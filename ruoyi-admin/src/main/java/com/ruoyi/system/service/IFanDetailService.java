package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.FanDetail;

/**
 * 球迷信息扩展Service接口
 * 
 * @author ck
 * @date 2025-12-07
 */
public interface IFanDetailService 
{
    /**
     * 查询球迷信息扩展
     * 
     * @param fanId 球迷信息扩展主键
     * @return 球迷信息扩展
     */
    public FanDetail selectFanDetailByFanId(Long fanId);

    /**
     * 查询球迷信息扩展列表
     * 
     * @param fanDetail 球迷信息扩展
     * @return 球迷信息扩展集合
     */
    public List<FanDetail> selectFanDetailList(FanDetail fanDetail);

    /**
     * 新增球迷信息扩展
     * 
     * @param fanDetail 球迷信息扩展
     * @return 结果
     */
    public int insertFanDetail(FanDetail fanDetail);

    /**
     * 修改球迷信息扩展
     * 
     * @param fanDetail 球迷信息扩展
     * @return 结果
     */
    public int updateFanDetail(FanDetail fanDetail);

    /**
     * 批量删除球迷信息扩展
     * 
     * @param fanIds 需要删除的球迷信息扩展主键集合
     * @return 结果
     */
    public int deleteFanDetailByFanIds(Long[] fanIds);

    /**
     * 删除球迷信息扩展信息
     * 
     * @param fanId 球迷信息扩展主键
     * @return 结果
     */
    public int deleteFanDetailByFanId(Long fanId);
}
