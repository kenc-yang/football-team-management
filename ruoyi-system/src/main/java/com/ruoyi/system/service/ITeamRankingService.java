package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.TeamRanking;

/**
 * 球队积分排名Service接口
 * 
 * @author ck
 * @date 2025-12-08
 */
public interface ITeamRankingService 
{
    /**
     * 查询球队积分排名
     * 
     * @param rankingId 球队积分排名主键
     * @return 球队积分排名
     */
    public TeamRanking selectTeamRankingByRankingId(Long rankingId);

    /**
     * 查询球队积分排名列表
     * 
     * @param teamRanking 球队积分排名
     * @return 球队积分排名集合
     */
    public List<TeamRanking> selectTeamRankingList(TeamRanking teamRanking);

    /**
     * 新增球队积分排名
     * 
     * @param teamRanking 球队积分排名
     * @return 结果
     */
    public int insertTeamRanking(TeamRanking teamRanking);

    /**
     * 修改球队积分排名
     * 
     * @param teamRanking 球队积分排名
     * @return 结果
     */
    public int updateTeamRanking(TeamRanking teamRanking);

    /**
     * 批量删除球队积分排名
     * 
     * @param rankingIds 需要删除的球队积分排名主键集合
     * @return 结果
     */
    public int deleteTeamRankingByRankingIds(Long[] rankingIds);

    /**
     * 删除球队积分排名信息
     * 
     * @param rankingId 球队积分排名主键
     * @return 结果
     */
    public int deleteTeamRankingByRankingId(Long rankingId);
}
