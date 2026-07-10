package com.ruoyi.system.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.MatchInfoMapper;
import com.ruoyi.system.domain.MatchInfo;
import com.ruoyi.system.service.IMatchInfoService;

/**
 * 比赛信息Service业务层处理
 * 
 * @author ck
 * @date 2025-12-08
 */
@Service
public class MatchInfoServiceImpl implements IMatchInfoService 
{
    @Autowired
    private MatchInfoMapper matchInfoMapper;

    /**
     * 查询比赛信息
     * 
     * @param matchId 比赛信息主键
     * @return 比赛信息
     */
    @Override
    public MatchInfo selectMatchInfoByMatchId(Long matchId)
    {
        return matchInfoMapper.selectMatchInfoByMatchId(matchId);
    }

    /**
     * 查询比赛信息列表
     * 
     * @param matchInfo 比赛信息
     * @return 比赛信息
     */
    @Override
    public List<MatchInfo> selectMatchInfoList(MatchInfo matchInfo)
    {
        return matchInfoMapper.selectMatchInfoList(matchInfo);
    }

    /**
     * 新增比赛信息
     * 
     * @param matchInfo 比赛信息
     * @return 结果
     */
    @Override
    public int insertMatchInfo(MatchInfo matchInfo)
    {
        matchInfo.setCreateTime(DateUtils.getNowDate());
        return matchInfoMapper.insertMatchInfo(matchInfo);
    }

    /**
     * 修改比赛信息
     * 
     * @param matchInfo 比赛信息
     * @return 结果
     */
    @Override
    public int updateMatchInfo(MatchInfo matchInfo)
    {
        matchInfo.setUpdateTime(DateUtils.getNowDate());
        return matchInfoMapper.updateMatchInfo(matchInfo);
    }

    /**
     * 批量删除比赛信息
     * 
     * @param matchIds 需要删除的比赛信息主键
     * @return 结果
     */
    @Override
    public int deleteMatchInfoByMatchIds(Long[] matchIds)
    {
        return matchInfoMapper.deleteMatchInfoByMatchIds(matchIds);
    }

    /**
     * 删除比赛信息信息
     * 
     * @param matchId 比赛信息主键
     * @return 结果
     */
    @Override
    public int deleteMatchInfoByMatchId(Long matchId)
    {
        return matchInfoMapper.deleteMatchInfoByMatchId(matchId);
    }
}
