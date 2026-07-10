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
import com.ruoyi.system.domain.MatchInfo;
import com.ruoyi.system.service.IMatchInfoService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 比赛信息Controller
 * 
 * @author ck
 * @date 2025-12-08
 */
@RestController
@RequestMapping("/system/infock")
public class MatchInfoController extends BaseController
{
    @Autowired
    private IMatchInfoService matchInfoService;

    /**
     * 查询比赛信息列表
     */
    @Anonymous
    @PreAuthorize("@ss.hasPermi('system:infock:list')")
    @GetMapping("/list")
    public TableDataInfo list(MatchInfo matchInfo)
    {
        startPage();
        List<MatchInfo> list = matchInfoService.selectMatchInfoList(matchInfo);
        return getDataTable(list);
    }

    /**
     * 导出比赛信息列表
     */
    @PreAuthorize("@ss.hasPermi('system:infock:export')")
    @Log(title = "比赛信息", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, MatchInfo matchInfo)
    {
        List<MatchInfo> list = matchInfoService.selectMatchInfoList(matchInfo);
        ExcelUtil<MatchInfo> util = new ExcelUtil<MatchInfo>(MatchInfo.class);
        util.exportExcel(response, list, "比赛信息数据");
    }

    /**
     * 获取比赛信息详细信息
     */
    @PreAuthorize("@ss.hasPermi('system:infock:query')")
    @GetMapping(value = "/{matchId}")
    public AjaxResult getInfo(@PathVariable("matchId") Long matchId)
    {
        return success(matchInfoService.selectMatchInfoByMatchId(matchId));
    }

    /**
     * 新增比赛信息
     */
    @PreAuthorize("@ss.hasPermi('system:infock:add')")
    @Log(title = "比赛信息", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody MatchInfo matchInfo)
    {
        return toAjax(matchInfoService.insertMatchInfo(matchInfo));
    }

    /**
     * 修改比赛信息
     */
    @PreAuthorize("@ss.hasPermi('system:infock:edit')")
    @Log(title = "比赛信息", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody MatchInfo matchInfo)
    {
        return toAjax(matchInfoService.updateMatchInfo(matchInfo));
    }

    /**
     * 删除比赛信息
     */
    @PreAuthorize("@ss.hasPermi('system:infock:remove')")
    @Log(title = "比赛信息", businessType = BusinessType.DELETE)
	@DeleteMapping("/{matchIds}")
    public AjaxResult remove(@PathVariable Long[] matchIds)
    {
        return toAjax(matchInfoService.deleteMatchInfoByMatchIds(matchIds));
    }
}
