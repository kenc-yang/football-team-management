package com.ruoyi.system.mapper;

import java.util.List;
import com.ruoyi.system.domain.MatchInfo;

/**
 * 比赛信息Mapper接口
 * 
 * @author ck
 * @date 2025-12-08
 */
public interface MatchInfoMapper 
{
    /**
     * 查询比赛信息
     * 
     * @param matchId 比赛信息主键
     * @return 比赛信息
     */
    public MatchInfo selectMatchInfoByMatchId(Long matchId);

    /**
     * 查询比赛信息列表
     * 
     * @param matchInfo 比赛信息
     * @return 比赛信息集合
     */
    public List<MatchInfo> selectMatchInfoList(MatchInfo matchInfo);

    /**
     * 新增比赛信息
     * 
     * @param matchInfo 比赛信息
     * @return 结果
     */
    public int insertMatchInfo(MatchInfo matchInfo);

    /**
     * 修改比赛信息
     * 
     * @param matchInfo 比赛信息
     * @return 结果
     */
    public int updateMatchInfo(MatchInfo matchInfo);

    /**
     * 删除比赛信息
     * 
     * @param matchId 比赛信息主键
     * @return 结果
     */
    public int deleteMatchInfoByMatchId(Long matchId);

    /**
     * 批量删除比赛信息
     * 
     * @param matchIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteMatchInfoByMatchIds(Long[] matchIds);
}
