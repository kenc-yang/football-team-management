package com.ruoyi.system.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.TeamRankingMapper;
import com.ruoyi.system.domain.TeamRanking;
import com.ruoyi.system.service.ITeamRankingService;

/**
 * 球队积分排名Service业务层处理
 * 
 * @author ck
 * @date 2025-12-08
 */
@Service
public class TeamRankingServiceImpl implements ITeamRankingService 
{
    @Autowired
    private TeamRankingMapper teamRankingMapper;

    /**
     * 查询球队积分排名
     * 
     * @param rankingId 球队积分排名主键
     * @return 球队积分排名
     */
    @Override
    public TeamRanking selectTeamRankingByRankingId(Long rankingId)
    {
        return teamRankingMapper.selectTeamRankingByRankingId(rankingId);
    }

    /**
     * 查询球队积分排名列表
     * 
     * @param teamRanking 球队积分排名
     * @return 球队积分排名
     */
    @Override
    public List<TeamRanking> selectTeamRankingList(TeamRanking teamRanking)
    {
        return teamRankingMapper.selectTeamRankingList(teamRanking);
    }

    /**
     * 新增球队积分排名
     * 
     * @param teamRanking 球队积分排名
     * @return 结果
     */
    @Override
    public int insertTeamRanking(TeamRanking teamRanking)
    {
        teamRanking.setCreateTime(DateUtils.getNowDate());
        return teamRankingMapper.insertTeamRanking(teamRanking);
    }

    /**
     * 修改球队积分排名
     * 
     * @param teamRanking 球队积分排名
     * @return 结果
     */
    @Override
    public int updateTeamRanking(TeamRanking teamRanking)
    {
        teamRanking.setUpdateTime(DateUtils.getNowDate());
        return teamRankingMapper.updateTeamRanking(teamRanking);
    }

    /**
     * 批量删除球队积分排名
     * 
     * @param rankingIds 需要删除的球队积分排名主键
     * @return 结果
     */
    @Override
    public int deleteTeamRankingByRankingIds(Long[] rankingIds)
    {
        return teamRankingMapper.deleteTeamRankingByRankingIds(rankingIds);
    }

    /**
     * 删除球队积分排名信息
     * 
     * @param rankingId 球队积分排名主键
     * @return 结果
     */
    @Override
    public int deleteTeamRankingByRankingId(Long rankingId)
    {
        return teamRankingMapper.deleteTeamRankingByRankingId(rankingId);
    }
}
