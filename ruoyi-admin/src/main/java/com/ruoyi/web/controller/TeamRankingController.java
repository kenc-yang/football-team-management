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
import com.ruoyi.system.domain.TeamRanking;
import com.ruoyi.system.service.ITeamRankingService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 球队积分排名Controller
 * 
 * @author ck
 * @date 2025-12-08
 */
@RestController
@RequestMapping("/system/rankingck")
public class TeamRankingController extends BaseController
{
    @Autowired
    private ITeamRankingService teamRankingService;

    /**
     * 查询球队积分排名列表
     */
    @Anonymous
    @PreAuthorize("@ss.hasPermi('system:rankingck:list')")
    @GetMapping("/list")
    public TableDataInfo list(TeamRanking teamRanking)
    {
        startPage();
        List<TeamRanking> list = teamRankingService.selectTeamRankingList(teamRanking);
        return getDataTable(list);
    }

    /**
     * 导出球队积分排名列表
     */
    @PreAuthorize("@ss.hasPermi('system:rankingck:export')")
    @Log(title = "球队积分排名", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, TeamRanking teamRanking)
    {
        List<TeamRanking> list = teamRankingService.selectTeamRankingList(teamRanking);
        ExcelUtil<TeamRanking> util = new ExcelUtil<TeamRanking>(TeamRanking.class);
        util.exportExcel(response, list, "球队积分排名数据");
    }

    /**
     * 获取球队积分排名详细信息
     */
    @PreAuthorize("@ss.hasPermi('system:rankingck:query')")
    @GetMapping(value = "/{rankingId}")
    public AjaxResult getInfo(@PathVariable("rankingId") Long rankingId)
    {
        return success(teamRankingService.selectTeamRankingByRankingId(rankingId));
    }

    /**
     * 新增球队积分排名
     */
    @PreAuthorize("@ss.hasPermi('system:rankingck:add')")
    @Log(title = "球队积分排名", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody TeamRanking teamRanking)
    {
        return toAjax(teamRankingService.insertTeamRanking(teamRanking));
    }

    /**
     * 修改球队积分排名
     */
    @PreAuthorize("@ss.hasPermi('system:rankingck:edit')")
    @Log(title = "球队积分排名", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody TeamRanking teamRanking)
    {
        return toAjax(teamRankingService.updateTeamRanking(teamRanking));
    }

    /**
     * 删除球队积分排名
     */
    @PreAuthorize("@ss.hasPermi('system:rankingck:remove')")
    @Log(title = "球队积分排名", businessType = BusinessType.DELETE)
	@DeleteMapping("/{rankingIds}")
    public AjaxResult remove(@PathVariable Long[] rankingIds)
    {
        return toAjax(teamRankingService.deleteTeamRankingByRankingIds(rankingIds));
    }
}
