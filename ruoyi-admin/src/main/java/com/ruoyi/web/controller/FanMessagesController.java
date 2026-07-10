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
import com.ruoyi.system.domain.FanMessages;
import com.ruoyi.system.service.IFanMessagesService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 球迷留言Controller
 * 
 * @author ck
 * @date 2025-12-08
 */
@RestController
@RequestMapping("/system/messagesck")
public class FanMessagesController extends BaseController
{
    @Autowired
    private IFanMessagesService fanMessagesService;

    /**
     * 查询球迷留言列表
     */
    @PreAuthorize("@ss.hasPermi('system:messagesck:list')")
    @GetMapping("/list")
    public TableDataInfo list(FanMessages fanMessages)
    {
        startPage();
        List<FanMessages> list = fanMessagesService.selectFanMessagesList(fanMessages);
        return getDataTable(list);
    }

    /**
     * 导出球迷留言列表
     */
    @PreAuthorize("@ss.hasPermi('system:messagesck:export')")
    @Log(title = "球迷留言", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, FanMessages fanMessages)
    {
        List<FanMessages> list = fanMessagesService.selectFanMessagesList(fanMessages);
        ExcelUtil<FanMessages> util = new ExcelUtil<FanMessages>(FanMessages.class);
        util.exportExcel(response, list, "球迷留言数据");
    }

    /**
     * 获取球迷留言详细信息
     */
    @PreAuthorize("@ss.hasPermi('system:messagesck:query')")
    @GetMapping(value = "/{messageId}")
    public AjaxResult getInfo(@PathVariable("messageId") Long messageId)
    {
        return success(fanMessagesService.selectFanMessagesByMessageId(messageId));
    }

    /**
     * 新增球迷留言
     */
    @PreAuthorize("@ss.hasPermi('system:messagesck:add')")
    @Log(title = "球迷留言", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody FanMessages fanMessages)
    {
        return toAjax(fanMessagesService.insertFanMessages(fanMessages));
    }

    /**
     * 修改球迷留言
     */
    @PreAuthorize("@ss.hasPermi('system:messagesck:edit')")
    @Log(title = "球迷留言", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody FanMessages fanMessages)
    {
        return toAjax(fanMessagesService.updateFanMessages(fanMessages));
    }

    /**
     * 删除球迷留言
     */
    @PreAuthorize("@ss.hasPermi('system:messagesck:remove')")
    @Log(title = "球迷留言", businessType = BusinessType.DELETE)
	@DeleteMapping("/{messageIds}")
    public AjaxResult remove(@PathVariable Long[] messageIds)
    {
        return toAjax(fanMessagesService.deleteFanMessagesByMessageIds(messageIds));
    }
}
