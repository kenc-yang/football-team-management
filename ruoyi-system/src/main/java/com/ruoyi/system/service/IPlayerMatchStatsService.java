package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.PlayerMatchStats;

/**
 * 球员比赛数据Service接口
 * 
 * @author ck
 * @date 2025-12-08
 */
public interface IPlayerMatchStatsService 
{
    /**
     * 查询球员比赛数据
     * 
     * @param statId 球员比赛数据主键
     * @return 球员比赛数据
     */
    public PlayerMatchStats selectPlayerMatchStatsByStatId(Long statId);

    /**
     * 查询球员比赛数据列表
     * 
     * @param playerMatchStats 球员比赛数据
     * @return 球员比赛数据集合
     */
    public List<PlayerMatchStats> selectPlayerMatchStatsList(PlayerMatchStats playerMatchStats);

    /**
     * 新增球员比赛数据
     * 
     * @param playerMatchStats 球员比赛数据
     * @return 结果
     */
    public int insertPlayerMatchStats(PlayerMatchStats playerMatchStats);

    /**
     * 修改球员比赛数据
     * 
     * @param playerMatchStats 球员比赛数据
     * @return 结果
     */
    public int updatePlayerMatchStats(PlayerMatchStats playerMatchStats);

    /**
     * 批量删除球员比赛数据
     * 
     * @param statIds 需要删除的球员比赛数据主键集合
     * @return 结果
     */
    public int deletePlayerMatchStatsByStatIds(Long[] statIds);

    /**
     * 删除球员比赛数据信息
     * 
     * @param statId 球员比赛数据主键
     * @return 结果
     */
    public int deletePlayerMatchStatsByStatId(Long statId);
}
