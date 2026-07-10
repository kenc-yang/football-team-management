package com.ruoyi.system.service.impl;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.ruoyi.system.mapper.DashboardMapper;
import com.ruoyi.system.service.IDashboardService;

/**
 * 首页数据Service实现
 * 
 * @author ck
 */
@Service
public class DashboardServiceImpl implements IDashboardService
{
    @Autowired
    private DashboardMapper dashboardMapper;

    @Override
    public Map<String, Object> getStatistics()
    {
        return dashboardMapper.selectStatistics();
    }

    @Override
    public List<Map<String, Object>> getRankings()
    {
        return dashboardMapper.selectRankings();
    }

    @Override
    public List<Map<String, Object>> getTopScorers()
    {
        return dashboardMapper.selectTopScorers();
    }

    @Override
    public List<Map<String, Object>> getRecentMatches()
    {
        return dashboardMapper.selectRecentMatches();
    }

    @Override
    public List<Map<String, Object>> getAnnouncements()
    {
        return dashboardMapper.selectAnnouncements();
    }
}
