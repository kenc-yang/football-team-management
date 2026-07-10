package com.ruoyi.system.mapper;

import java.util.List;
import com.ruoyi.system.domain.TeamRanking;

/**
 * 球队积分排名Mapper接口
 * 
 * @author ck
 * @date 2025-12-08
 */
public interface TeamRankingMapper 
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
     * 删除球队积分排名
     * 
     * @param rankingId 球队积分排名主键
     * @return 结果
     */
    public int deleteTeamRankingByRankingId(Long rankingId);

    /**
     * 批量删除球队积分排名
     * 
     * @param rankingIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteTeamRankingByRankingIds(Long[] rankingIds);
}
