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
import com.ruoyi.system.domain.FanDetail;
import com.ruoyi.system.service.IFanDetailService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 球迷信息扩展Controller
 * 
 * @author ck
 * @date 2025-12-08
 */
@RestController
@RequestMapping("/system/detailck")
public class FanDetailController extends BaseController
{
    @Autowired
    private IFanDetailService fanDetailService;

    /**
     * 查询球迷信息扩展列表
     */
    @PreAuthorize("@ss.hasPermi('system:detailck:list')")
    @GetMapping("/list")
    public TableDataInfo list(FanDetail fanDetail)
    {
        startPage();
        List<FanDetail> list = fanDetailService.selectFanDetailList(fanDetail);
        return getDataTable(list);
    }

    /**
     * 导出球迷信息扩展列表
     */
    @PreAuthorize("@ss.hasPermi('system:detailck:export')")
    @Log(title = "球迷信息扩展", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, FanDetail fanDetail)
    {
        List<FanDetail> list = fanDetailService.selectFanDetailList(fanDetail);
        ExcelUtil<FanDetail> util = new ExcelUtil<FanDetail>(FanDetail.class);
        util.exportExcel(response, list, "球迷信息扩展数据");
    }

    /**
     * 获取球迷信息扩展详细信息
     */
    @PreAuthorize("@ss.hasPermi('system:detailck:query')")
    @GetMapping(value = "/{fanId}")
    public AjaxResult getInfo(@PathVariable("fanId") Long fanId)
    {
        return success(fanDetailService.selectFanDetailByFanId(fanId));
    }

    /**
     * 新增球迷信息扩展
     */
    @PreAuthorize("@ss.hasPermi('system:detailck:add')")
    @Log(title = "球迷信息扩展", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody FanDetail fanDetail)
    {
        return toAjax(fanDetailService.insertFanDetail(fanDetail));
    }

    /**
     * 修改球迷信息扩展
     */
    @PreAuthorize("@ss.hasPermi('system:detailck:edit')")
    @Log(title = "球迷信息扩展", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody FanDetail fanDetail)
    {
        return toAjax(fanDetailService.updateFanDetail(fanDetail));
    }

    /**
     * 删除球迷信息扩展
     */
    @PreAuthorize("@ss.hasPermi('system:detailck:remove')")
    @Log(title = "球迷信息扩展", businessType = BusinessType.DELETE)
	@DeleteMapping("/{fanIds}")
    public AjaxResult remove(@PathVariable Long[] fanIds)
    {
        return toAjax(fanDetailService.deleteFanDetailByFanIds(fanIds));
    }
}
