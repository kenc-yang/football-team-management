package com.ruoyi.system.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.PlayerMatchStatsMapper;
import com.ruoyi.system.domain.PlayerMatchStats;
import com.ruoyi.system.service.IPlayerMatchStatsService;

/**
 * 球员比赛数据Service业务层处理
 * 
 * @author ck
 * @date 2025-12-08
 */
@Service
public class PlayerMatchStatsServiceImpl implements IPlayerMatchStatsService 
{
    @Autowired
    private PlayerMatchStatsMapper playerMatchStatsMapper;

    /**
     * 查询球员比赛数据
     * 
     * @param statId 球员比赛数据主键
     * @return 球员比赛数据
     */
    @Override
    public PlayerMatchStats selectPlayerMatchStatsByStatId(Long statId)
    {
        return playerMatchStatsMapper.selectPlayerMatchStatsByStatId(statId);
    }

    /**
     * 查询球员比赛数据列表
     * 
     * @param playerMatchStats 球员比赛数据
     * @return 球员比赛数据
     */
    @Override
    public List<PlayerMatchStats> selectPlayerMatchStatsList(PlayerMatchStats playerMatchStats)
    {
        return playerMatchStatsMapper.selectPlayerMatchStatsList(playerMatchStats);
    }

    /**
     * 新增球员比赛数据
     * 
     * @param playerMatchStats 球员比赛数据
     * @return 结果
     */
    @Override
    public int insertPlayerMatchStats(PlayerMatchStats playerMatchStats)
    {
        playerMatchStats.setCreateTime(DateUtils.getNowDate());
        return playerMatchStatsMapper.insertPlayerMatchStats(playerMatchStats);
    }

    /**
     * 修改球员比赛数据
     * 
     * @param playerMatchStats 球员比赛数据
     * @return 结果
     */
    @Override
    public int updatePlayerMatchStats(PlayerMatchStats playerMatchStats)
    {
        return playerMatchStatsMapper.updatePlayerMatchStats(playerMatchStats);
    }

    /**
     * 批量删除球员比赛数据
     * 
     * @param statIds 需要删除的球员比赛数据主键
     * @return 结果
     */
    @Override
    public int deletePlayerMatchStatsByStatIds(Long[] statIds)
    {
        return playerMatchStatsMapper.deletePlayerMatchStatsByStatIds(statIds);
    }

    /**
     * 删除球员比赛数据信息
     * 
     * @param statId 球员比赛数据主键
     * @return 结果
     */
    @Override
    public int deletePlayerMatchStatsByStatId(Long statId)
    {
        return playerMatchStatsMapper.deletePlayerMatchStatsByStatId(statId);
    }
}
