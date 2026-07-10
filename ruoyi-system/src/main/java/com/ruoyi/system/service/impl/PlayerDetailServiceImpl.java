package com.ruoyi.system.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.PlayerDetailMapper;
import com.ruoyi.system.domain.PlayerDetail;
import com.ruoyi.system.service.IPlayerDetailService;

/**
 * 球员详细信息Service业务层处理
 * 
 * @author ck
 * @date 2025-12-08
 */
@Service
public class PlayerDetailServiceImpl implements IPlayerDetailService 
{
    @Autowired
    private PlayerDetailMapper playerDetailMapper;

    /**
     * 查询球员详细信息
     * 
     * @param playerId 球员详细信息主键
     * @return 球员详细信息
     */
    @Override
    public PlayerDetail selectPlayerDetailByPlayerId(Long playerId)
    {
        return playerDetailMapper.selectPlayerDetailByPlayerId(playerId);
    }

    /**
     * 查询球员详细信息列表
     * 
     * @param playerDetail 球员详细信息
     * @return 球员详细信息
     */
    @Override
    public List<PlayerDetail> selectPlayerDetailList(PlayerDetail playerDetail)
    {
        return playerDetailMapper.selectPlayerDetailList(playerDetail);
    }

    /**
     * 新增球员详细信息
     * 
     * @param playerDetail 球员详细信息
     * @return 结果
     */
    @Override
    public int insertPlayerDetail(PlayerDetail playerDetail)
    {
        playerDetail.setCreateTime(DateUtils.getNowDate());
        return playerDetailMapper.insertPlayerDetail(playerDetail);
    }

    /**
     * 修改球员详细信息
     * 
     * @param playerDetail 球员详细信息
     * @return 结果
     */
    @Override
    public int updatePlayerDetail(PlayerDetail playerDetail)
    {
        playerDetail.setUpdateTime(DateUtils.getNowDate());
        return playerDetailMapper.updatePlayerDetail(playerDetail);
    }

    /**
     * 批量删除球员详细信息
     * 
     * @param playerIds 需要删除的球员详细信息主键
     * @return 结果
     */
    @Override
    public int deletePlayerDetailByPlayerIds(Long[] playerIds)
    {
        return playerDetailMapper.deletePlayerDetailByPlayerIds(playerIds);
    }

    /**
     * 删除球员详细信息信息
     * 
     * @param playerId 球员详细信息主键
     * @return 结果
     */
    @Override
    public int deletePlayerDetailByPlayerId(Long playerId)
    {
        return playerDetailMapper.deletePlayerDetailByPlayerId(playerId);
    }
}
