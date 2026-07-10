package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.FootballTeam;

/**
 * 球队信息Service接口
 * 
 * @author ck
 * @date 2025-12-08
 */
public interface IFootballTeamService 
{
    /**
     * 查询球队信息
     * 
     * @param teamId 球队信息主键
     * @return 球队信息
     */
    public FootballTeam selectFootballTeamByTeamId(Long teamId);

    /**
     * 查询球队信息列表
     * 
     * @param footballTeam 球队信息
     * @return 球队信息集合
     */
    public List<FootballTeam> selectFootballTeamList(FootballTeam footballTeam);

    /**
     * 新增球队信息
     * 
     * @param footballTeam 球队信息
     * @return 结果
     */
    public int insertFootballTeam(FootballTeam footballTeam);

    /**
     * 修改球队信息
     * 
     * @param footballTeam 球队信息
     * @return 结果
     */
    public int updateFootballTeam(FootballTeam footballTeam);

    /**
     * 批量删除球队信息
     * 
     * @param teamIds 需要删除的球队信息主键集合
     * @return 结果
     */
    public int deleteFootballTeamByTeamIds(Long[] teamIds);

    /**
     * 删除球队信息信息
     * 
     * @param teamId 球队信息主键
     * @return 结果
     */
    public int deleteFootballTeamByTeamId(Long teamId);
}
