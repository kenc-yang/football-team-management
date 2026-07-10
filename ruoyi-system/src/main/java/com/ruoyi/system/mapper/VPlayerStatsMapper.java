package com.ruoyi.system.mapper;

import java.util.List;
import com.ruoyi.system.domain.VPlayerStats;

/**
 * VIEWMapper接口
 * 
 * @author ck
 * @date 2025-12-07
 */
public interface VPlayerStatsMapper 
{
    /**
     * 查询VIEW
     * 
     * @param playerId VIEW主键
     * @return VIEW
     */
    public VPlayerStats selectVPlayerStatsByPlayerId(Long playerId);

    /**
     * 查询VIEW列表
     * 
     * @param vPlayerStats VIEW
     * @return VIEW集合
     */
    public List<VPlayerStats> selectVPlayerStatsList(VPlayerStats vPlayerStats);

    /**
     * 新增VIEW
     * 
     * @param vPlayerStats VIEW
     * @return 结果
     */
    public int insertVPlayerStats(VPlayerStats vPlayerStats);

    /**
     * 修改VIEW
     * 
     * @param vPlayerStats VIEW
     * @return 结果
     */
    public int updateVPlayerStats(VPlayerStats vPlayerStats);

    /**
     * 删除VIEW
     * 
     * @param playerId VIEW主键
     * @return 结果
     */
    public int deleteVPlayerStatsByPlayerId(Long playerId);

    /**
     * 批量删除VIEW
     * 
     * @param playerIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteVPlayerStatsByPlayerIds(Long[] playerIds);
}
