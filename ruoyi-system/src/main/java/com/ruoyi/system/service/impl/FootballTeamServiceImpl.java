package com.ruoyi.system.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.FootballTeamMapper;
import com.ruoyi.system.domain.FootballTeam;
import com.ruoyi.system.service.IFootballTeamService;

/**
 * 球队信息Service业务层处理
 * 
 * @author ck
 * @date 2025-12-08
 */
@Service
public class FootballTeamServiceImpl implements IFootballTeamService 
{
    @Autowired
    private FootballTeamMapper footballTeamMapper;

    /**
     * 查询球队信息
     * 
     * @param teamId 球队信息主键
     * @return 球队信息
     */
    @Override
    public FootballTeam selectFootballTeamByTeamId(Long teamId)
    {
        return footballTeamMapper.selectFootballTeamByTeamId(teamId);
    }

    /**
     * 查询球队信息列表
     * 
     * @param footballTeam 球队信息
     * @return 球队信息
     */
    @Override
    public List<FootballTeam> selectFootballTeamList(FootballTeam footballTeam)
    {
        return footballTeamMapper.selectFootballTeamList(footballTeam);
    }

    /**
     * 新增球队信息
     * 
     * @param footballTeam 球队信息
     * @return 结果
     */
    @Override
    public int insertFootballTeam(FootballTeam footballTeam)
    {
        footballTeam.setCreateTime(DateUtils.getNowDate());
        return footballTeamMapper.insertFootballTeam(footballTeam);
    }

    /**
     * 修改球队信息
     * 
     * @param footballTeam 球队信息
     * @return 结果
     */
    @Override
    public int updateFootballTeam(FootballTeam footballTeam)
    {
        footballTeam.setUpdateTime(DateUtils.getNowDate());
        return footballTeamMapper.updateFootballTeam(footballTeam);
    }

    /**
     * 批量删除球队信息
     * 
     * @param teamIds 需要删除的球队信息主键
     * @return 结果
     */
    @Override
    public int deleteFootballTeamByTeamIds(Long[] teamIds)
    {
        return footballTeamMapper.deleteFootballTeamByTeamIds(teamIds);
    }

    /**
     * 删除球队信息信息
     * 
     * @param teamId 球队信息主键
     * @return 结果
     */
    @Override
    public int deleteFootballTeamByTeamId(Long teamId)
    {
        return footballTeamMapper.deleteFootballTeamByTeamId(teamId);
    }
}
