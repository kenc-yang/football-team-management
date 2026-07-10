package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.PlayerDetail;

/**
 * 球员详细信息Service接口
 * 
 * @author ck
 * @date 2025-12-08
 */
public interface IPlayerDetailService 
{
    /**
     * 查询球员详细信息
     * 
     * @param playerId 球员详细信息主键
     * @return 球员详细信息
     */
    public PlayerDetail selectPlayerDetailByPlayerId(Long playerId);

    /**
     * 查询球员详细信息列表
     * 
     * @param playerDetail 球员详细信息
     * @return 球员详细信息集合
     */
    public List<PlayerDetail> selectPlayerDetailList(PlayerDetail playerDetail);

    /**
     * 新增球员详细信息
     * 
     * @param playerDetail 球员详细信息
     * @return 结果
     */
    public int insertPlayerDetail(PlayerDetail playerDetail);

    /**
     * 修改球员详细信息
     * 
     * @param playerDetail 球员详细信息
     * @return 结果
     */
    public int updatePlayerDetail(PlayerDetail playerDetail);

    /**
     * 批量删除球员详细信息
     * 
     * @param playerIds 需要删除的球员详细信息主键集合
     * @return 结果
     */
    public int deletePlayerDetailByPlayerIds(Long[] playerIds);

    /**
     * 删除球员详细信息信息
     * 
     * @param playerId 球员详细信息主键
     * @return 结果
     */
    public int deletePlayerDetailByPlayerId(Long playerId);
}
