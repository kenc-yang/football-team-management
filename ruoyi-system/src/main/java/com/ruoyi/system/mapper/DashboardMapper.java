package com.ruoyi.system.mapper;

import java.util.List;
import java.util.Map;

/**
 * 首页数据Mapper接口
 * 
 * @author ck
 */
public interface DashboardMapper
{
    Map<String, Object> selectStatistics();

    List<Map<String, Object>> selectRankings();

    List<Map<String, Object>> selectTopScorers();

    List<Map<String, Object>> selectRecentMatches();

    List<Map<String, Object>> selectAnnouncements();
}
