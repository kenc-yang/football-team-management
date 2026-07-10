package com.ruoyi.web.controller;
import com.ruoyi.system.domain.FootballTeam;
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
import com.ruoyi.system.service.IFootballTeamService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 球队信息Controller
 * 
 * @author ck
 * @date 2025-12-08
 */
@RestController
@RequestMapping("/system/teamck")
public class FootballTeamController extends BaseController
{
    @Autowired
    private IFootballTeamService footballTeamService;

    /**
     * 查询球队信息列表
     */
    @Anonymous
    @PreAuthorize("@ss.hasPermi('system:teamck:list')")
    @GetMapping("/list")
    public TableDataInfo list(FootballTeam footballTeam)
    {
        startPage();
        List<FootballTeam> list = footballTeamService.selectFootballTeamList(footballTeam);
        return getDataTable(list);
    }

    /**
     * 导出球队信息列表
     */
    @PreAuthorize("@ss.hasPermi('system:teamck:export')")
    @Log(title = "球队信息", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, FootballTeam footballTeam)
    {
        List<FootballTeam> list = footballTeamService.selectFootballTeamList(footballTeam);
        ExcelUtil<FootballTeam> util = new ExcelUtil<FootballTeam>(FootballTeam.class);
        util.exportExcel(response, list, "球队信息数据");
    }

    /**
     * 获取球队信息详细信息
     */
    @PreAuthorize("@ss.hasPermi('system:teamck:query')")
    @GetMapping(value = "/{teamId}")
    public AjaxResult getInfo(@PathVariable("teamId") Long teamId)
    {
        return success(footballTeamService.selectFootballTeamByTeamId(teamId));
    }

    /**
     * 新增球队信息
     */
    @PreAuthorize("@ss.hasPermi('system:teamck:add')")
    @Log(title = "球队信息", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody FootballTeam footballTeam)
    {
        return toAjax(footballTeamService.insertFootballTeam(footballTeam));
    }

    /**
     * 修改球队信息
     */
    @PreAuthorize("@ss.hasPermi('system:teamck:edit')")
    @Log(title = "球队信息", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody FootballTeam footballTeam)
    {
        return toAjax(footballTeamService.updateFootballTeam(footballTeam));
    }

    /**
     * 删除球队信息
     */
    @PreAuthorize("@ss.hasPermi('system:teamck:remove')")
    @Log(title = "球队信息", businessType = BusinessType.DELETE)
	@DeleteMapping("/{teamIds}")
    public AjaxResult remove(@PathVariable Long[] teamIds)
    {
        return toAjax(footballTeamService.deleteFootballTeamByTeamIds(teamIds));
    }
}
