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
import com.ruoyi.system.domain.FootballNews;
import com.ruoyi.system.service.IFootballNewsService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 足球新闻公告Controller
 * 
 * @author ck
 * @date 2025-12-08
 */
@RestController
@RequestMapping("/system/newsck")
public class FootballNewsController extends BaseController
{
    @Autowired
    private IFootballNewsService footballNewsService;

    /**
     * 查询足球新闻公告列表
     */
    @PreAuthorize("@ss.hasPermi('system:newsck:list')")
    @GetMapping("/list")
    public TableDataInfo list(FootballNews footballNews)
    {
        startPage();
        List<FootballNews> list = footballNewsService.selectFootballNewsList(footballNews);
        return getDataTable(list);
    }

    /**
     * 导出足球新闻公告列表
     */
    @PreAuthorize("@ss.hasPermi('system:newsck:export')")
    @Log(title = "足球新闻公告", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, FootballNews footballNews)
    {
        List<FootballNews> list = footballNewsService.selectFootballNewsList(footballNews);
        ExcelUtil<FootballNews> util = new ExcelUtil<FootballNews>(FootballNews.class);
        util.exportExcel(response, list, "足球新闻公告数据");
    }

    /**
     * 获取足球新闻公告详细信息
     */
    @PreAuthorize("@ss.hasPermi('system:newsck:query')")
    @GetMapping(value = "/{newsId}")
    public AjaxResult getInfo(@PathVariable("newsId") Long newsId)
    {
        return success(footballNewsService.selectFootballNewsByNewsId(newsId));
    }

    /**
     * 新增足球新闻公告
     */
    @PreAuthorize("@ss.hasPermi('system:newsck:add')")
    @Log(title = "足球新闻公告", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody FootballNews footballNews)
    {
        return toAjax(footballNewsService.insertFootballNews(footballNews));
    }

    /**
     * 修改足球新闻公告
     */
    @PreAuthorize("@ss.hasPermi('system:newsck:edit')")
    @Log(title = "足球新闻公告", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody FootballNews footballNews)
    {
        return toAjax(footballNewsService.updateFootballNews(footballNews));
    }

    /**
     * 删除足球新闻公告
     */
    @PreAuthorize("@ss.hasPermi('system:newsck:remove')")
    @Log(title = "足球新闻公告", businessType = BusinessType.DELETE)
	@DeleteMapping("/{newsIds}")
    public AjaxResult remove(@PathVariable Long[] newsIds)
    {
        return toAjax(footballNewsService.deleteFootballNewsByNewsIds(newsIds));
    }
}
