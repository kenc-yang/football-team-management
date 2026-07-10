package com.ruoyi.system.mapper;

import java.util.List;
import com.ruoyi.system.domain.VTeamRanking;

/**
 * VIEWMapper接口
 * 
 * @author ck
 * @date 2025-12-07
 */
public interface VTeamRankingMapper 
{
    /**
     * 查询VIEW
     * 
     * @param teamId VIEW主键
     * @return VIEW
     */
    public VTeamRanking selectVTeamRankingByTeamId(Long teamId);

    /**
     * 查询VIEW列表
     * 
     * @param vTeamRanking VIEW
     * @return VIEW集合
     */
    public List<VTeamRanking> selectVTeamRankingList(VTeamRanking vTeamRanking);

    /**
     * 新增VIEW
     * 
     * @param vTeamRanking VIEW
     * @return 结果
     */
    public int insertVTeamRanking(VTeamRanking vTeamRanking);

    /**
     * 修改VIEW
     * 
     * @param vTeamRanking VIEW
     * @return 结果
     */
    public int updateVTeamRanking(VTeamRanking vTeamRanking);

    /**
     * 删除VIEW
     * 
     * @param teamId VIEW主键
     * @return 结果
     */
    public int deleteVTeamRankingByTeamId(Long teamId);

    /**
     * 批量删除VIEW
     * 
     * @param teamIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteVTeamRankingByTeamIds(Long[] teamIds);
}
