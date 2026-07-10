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
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.system.domain.CompetitionType;
import com.ruoyi.system.service.ICompetitionTypeService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 赛事类型Controller
 * 
 * @author ck
 * @date 2025-12-07
 */
@RestController
@RequestMapping("/system/typeck")
public class CompetitionTypeController extends BaseController
{
    @Autowired
    private ICompetitionTypeService competitionTypeService;

    /**
     * 查询赛事类型列表
     */
    @PreAuthorize("@ss.hasPermi('system:typeck:list')")
    @GetMapping("/list")
    public TableDataInfo list(CompetitionType competitionType)
    {
        startPage();
        List<CompetitionType> list = competitionTypeService.selectCompetitionTypeList(competitionType);
        return getDataTable(list);
    }

    /**
     * 导出赛事类型列表
     */
    @PreAuthorize("@ss.hasPermi('system:typeck:export')")
    @Log(title = "赛事类型", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, CompetitionType competitionType)
    {
        List<CompetitionType> list = competitionTypeService.selectCompetitionTypeList(competitionType);
        ExcelUtil<CompetitionType> util = new ExcelUtil<CompetitionType>(CompetitionType.class);
        util.exportExcel(response, list, "赛事类型数据");
    }

    /**
     * 获取赛事类型详细信息
     */
    @PreAuthorize("@ss.hasPermi('system:typeck:query')")
    @GetMapping(value = "/{typeId}")
    public AjaxResult getInfo(@PathVariable("typeId") Long typeId)
    {
        return success(competitionTypeService.selectCompetitionTypeByTypeId(typeId));
    }

    /**
     * 新增赛事类型
     */
    @PreAuthorize("@ss.hasPermi('system:typeck:add')")
    @Log(title = "赛事类型", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody CompetitionType competitionType)
    {
        return toAjax(competitionTypeService.insertCompetitionType(competitionType));
    }

    /**
     * 修改赛事类型
     */
    @PreAuthorize("@ss.hasPermi('system:typeck:edit')")
    @Log(title = "赛事类型", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody CompetitionType competitionType)
    {
        return toAjax(competitionTypeService.updateCompetitionType(competitionType));
    }

    /**
     * 删除赛事类型
     */
    @PreAuthorize("@ss.hasPermi('system:typeck:remove')")
    @Log(title = "赛事类型", businessType = BusinessType.DELETE)
	@DeleteMapping("/{typeIds}")
    public AjaxResult remove(@PathVariable Long[] typeIds)
    {
        return toAjax(competitionTypeService.deleteCompetitionTypeByTypeIds(typeIds));
    }
}
