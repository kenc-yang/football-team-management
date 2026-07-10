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
import com.ruoyi.system.domain.PlayerDetail;
import com.ruoyi.system.service.IPlayerDetailService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 球员详细信息Controller
 * 
 * @author ck
 * @date 2025-12-08
 */
@RestController
@RequestMapping("/system/player")
public class PlayerDetailController extends BaseController
{
    @Autowired
    private IPlayerDetailService playerDetailService;

    /**
     * 查询球员详细信息列表
     */
    @Anonymous
    @PreAuthorize("@ss.hasPermi('system:detailck:list')")
    @GetMapping("/list")
    public TableDataInfo list(PlayerDetail playerDetail)
    {
        startPage();
        List<PlayerDetail> list = playerDetailService.selectPlayerDetailList(playerDetail);
        return getDataTable(list);
    }

    /**
     * 导出球员详细信息列表
     */
    @PreAuthorize("@ss.hasPermi('system:detailck:export')")
    @Log(title = "球员详细信息", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, PlayerDetail playerDetail)
    {
        List<PlayerDetail> list = playerDetailService.selectPlayerDetailList(playerDetail);
        ExcelUtil<PlayerDetail> util = new ExcelUtil<PlayerDetail>(PlayerDetail.class);
        util.exportExcel(response, list, "球员详细信息数据");
    }

    /**
     * 获取球员详细信息详细信息
     */
    @PreAuthorize("@ss.hasPermi('system:detailck:query')")
    @GetMapping(value = "/{playerId}")
    public AjaxResult getInfo(@PathVariable("playerId") Long playerId)
    {
        return success(playerDetailService.selectPlayerDetailByPlayerId(playerId));
    }

    /**
     * 新增球员详细信息
     */
    @PreAuthorize("@ss.hasPermi('system:detailck:add')")
    @Log(title = "球员详细信息", businessType = BusinessType.INSERT)
    @PostMapping("/detailck")
    public AjaxResult add(@RequestBody PlayerDetail playerDetail)
    {
        return toAjax(playerDetailService.insertPlayerDetail(playerDetail));
    }

    /**
     * 修改球员详细信息
     */
    @PreAuthorize("@ss.hasPermi('system:detailck:edit')")
    @Log(title = "球员详细信息", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody PlayerDetail playerDetail)
    {
        return toAjax(playerDetailService.updatePlayerDetail(playerDetail));
    }

    /**
     * 删除球员详细信息
     */
    @PreAuthorize("@ss.hasPermi('system:detailck:remove')")
    @Log(title = "球员详细信息", businessType = BusinessType.DELETE)
	@DeleteMapping("/{playerIds}")
    public AjaxResult remove(@PathVariable Long[] playerIds)
    {
        return toAjax(playerDetailService.deletePlayerDetailByPlayerIds(playerIds));
    }
}
