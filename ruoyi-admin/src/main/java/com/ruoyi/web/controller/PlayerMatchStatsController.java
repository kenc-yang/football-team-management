package com.ruoyi.web.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.annotation.Anonymous;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.system.domain.PlayerMatchStats;
import com.ruoyi.system.service.IPlayerMatchStatsService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

@RestController
@RequestMapping("/system/statsck")
public class PlayerMatchStatsController extends BaseController
{
    @Autowired
    private IPlayerMatchStatsService playerMatchStatsService;

    @Anonymous
    @PreAuthorize("@ss.hasPermi('system:statsck:list')")
    @GetMapping("/list")
    public TableDataInfo list(PlayerMatchStats playerMatchStats)
    {
        startPage();
        List<PlayerMatchStats> list = playerMatchStatsService.selectPlayerMatchStatsList(playerMatchStats);
        return getDataTable(list);
    }

    @PreAuthorize("@ss.hasPermi('system:statsck:export')")
    @Log(title = "球员比赛数据", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, PlayerMatchStats playerMatchStats)
    {
        List<PlayerMatchStats> list = playerMatchStatsService.selectPlayerMatchStatsList(playerMatchStats);
        ExcelUtil<PlayerMatchStats> util = new ExcelUtil<PlayerMatchStats>(PlayerMatchStats.class);
        util.exportExcel(response, list, "球员比赛数据数据");
    }

    @Anonymous
    @PreAuthorize("@ss.hasPermi('system:statsck:query')")
    @GetMapping(value = "/{statId}")
    public AjaxResult getInfo(@PathVariable("statId") Long statId)
    {
        return success(playerMatchStatsService.selectPlayerMatchStatsByStatId(statId));
    }

    @PreAuthorize("@ss.hasPermi('system:statsck:add')")
    @Log(title = "球员比赛数据", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody PlayerMatchStats playerMatchStats)
    {
        return toAjax(playerMatchStatsService.insertPlayerMatchStats(playerMatchStats));
    }

    @PreAuthorize("@ss.hasPermi('system:statsck:edit')")
    @Log(title = "球员比赛数据", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody PlayerMatchStats playerMatchStats)
    {
        return toAjax(playerMatchStatsService.updatePlayerMatchStats(playerMatchStats));
    }

    @PreAuthorize("@ss.hasPermi('system:statsck:remove')")
    @Log(title = "球员比赛数据", businessType = BusinessType.DELETE)
	@DeleteMapping("/{statIds}")
    public AjaxResult remove(@PathVariable Long[] statIds)
    {
        return toAjax(playerMatchStatsService.deletePlayerMatchStatsByStatIds(statIds));
    }
}
