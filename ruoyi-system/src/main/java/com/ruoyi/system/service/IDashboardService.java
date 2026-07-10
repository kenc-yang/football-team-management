package com.ruoyi.system.service;

import java.util.List;
import java.util.Map;

/**
 * 首页数据Service接口
 * 
 * @author ck
 */
public interface IDashboardService
{
    Map<String, Object> getStatistics();

    List<Map<String, Object>> getRankings();

    List<Map<String, Object>> getTopScorers();

    List<Map<String, Object>> getRecentMatches();

    List<Map<String, Object>> getAnnouncements();
}
