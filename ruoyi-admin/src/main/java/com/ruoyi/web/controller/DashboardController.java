package com.ruoyi.web.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.ruoyi.common.annotation.Anonymous;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.system.service.IDashboardService;

/**
 * 首页数据Controller
 * 
 * @author ck
 */
@Anonymous
@RestController
@RequestMapping("/system/dashboard")
public class DashboardController extends BaseController
{
    @Autowired
    private IDashboardService dashboardService;

    @GetMapping("/statistics")
    public AjaxResult getStatistics()
    {
        Map<String, Object> statistics = dashboardService.getStatistics();
        return success(statistics);
    }

    @GetMapping("/rankings")
    public AjaxResult getRankings()
    {
        List<Map<String, Object>> rankings = dashboardService.getRankings();
        return success(rankings);
    }

    @GetMapping("/topScorers")
    public AjaxResult getTopScorers()
    {
        List<Map<String, Object>> topScorers = dashboardService.getTopScorers();
        return success(topScorers);
    }

    @GetMapping("/recentMatches")
    public AjaxResult getRecentMatches()
    {
        List<Map<String, Object>> recentMatches = dashboardService.getRecentMatches();
        return success(recentMatches);
    }

    @GetMapping("/announcements")
    public AjaxResult getAnnouncements()
    {
        List<Map<String, Object>> announcements = dashboardService.getAnnouncements();
        return success(announcements);
    }

    @GetMapping("/all")
    public AjaxResult getAll()
    {
        Map<String, Object> result = new HashMap<>();
        result.put("statistics", dashboardService.getStatistics());
        result.put("rankings", dashboardService.getRankings());
        result.put("topScorers", dashboardService.getTopScorers());
        result.put("recentMatches", dashboardService.getRecentMatches());
        result.put("announcements", dashboardService.getAnnouncements());
        return success(result);
    }
}
