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
import com.ruoyi.system.domain.TransferRecord;
import com.ruoyi.system.service.ITransferRecordService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 转会记录Controller
 * 
 * @author ck
 * @date 2025-12-08
 */
@RestController
@RequestMapping("/system/recordck")
public class TransferRecordController extends BaseController
{
    @Autowired
    private ITransferRecordService transferRecordService;

    /**
     * 查询转会记录列表
     */
    @PreAuthorize("@ss.hasPermi('system:recordck:list')")
    @GetMapping("/list")
    public TableDataInfo list(TransferRecord transferRecord)
    {
        startPage();
        List<TransferRecord> list = transferRecordService.selectTransferRecordList(transferRecord);
        return getDataTable(list);
    }

    /**
     * 导出转会记录列表
     */
    @PreAuthorize("@ss.hasPermi('system:recordck:export')")
    @Log(title = "转会记录", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, TransferRecord transferRecord)
    {
        List<TransferRecord> list = transferRecordService.selectTransferRecordList(transferRecord);
        ExcelUtil<TransferRecord> util = new ExcelUtil<TransferRecord>(TransferRecord.class);
        util.exportExcel(response, list, "转会记录数据");
    }

    /**
     * 获取转会记录详细信息
     */
    @PreAuthorize("@ss.hasPermi('system:recordck:query')")
    @GetMapping(value = "/{transferId}")
    public AjaxResult getInfo(@PathVariable("transferId") Long transferId)
    {
        return success(transferRecordService.selectTransferRecordByTransferId(transferId));
    }

    /**
     * 新增转会记录
     */
    @PreAuthorize("@ss.hasPermi('system:recordck:add')")
    @Log(title = "转会记录", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody TransferRecord transferRecord)
    {
        return toAjax(transferRecordService.insertTransferRecord(transferRecord));
    }

    /**
     * 修改转会记录
     */
    @PreAuthorize("@ss.hasPermi('system:recordck:edit')")
    @Log(title = "转会记录", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody TransferRecord transferRecord)
    {
        return toAjax(transferRecordService.updateTransferRecord(transferRecord));
    }

    /**
     * 删除转会记录
     */
    @PreAuthorize("@ss.hasPermi('system:recordck:remove')")
    @Log(title = "转会记录", businessType = BusinessType.DELETE)
	@DeleteMapping("/{transferIds}")
    public AjaxResult remove(@PathVariable Long[] transferIds)
    {
        return toAjax(transferRecordService.deleteTransferRecordByTransferIds(transferIds));
    }
}
