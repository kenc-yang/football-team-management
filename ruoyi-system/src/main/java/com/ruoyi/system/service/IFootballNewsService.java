package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.FootballNews;

/**
 * 足球新闻公告Service接口
 * 
 * @author ck
 * @date 2025-12-08
 */
public interface IFootballNewsService 
{
    /**
     * 查询足球新闻公告
     * 
     * @param newsId 足球新闻公告主键
     * @return 足球新闻公告
     */
    public FootballNews selectFootballNewsByNewsId(Long newsId);

    /**
     * 查询足球新闻公告列表
     * 
     * @param footballNews 足球新闻公告
     * @return 足球新闻公告集合
     */
    public List<FootballNews> selectFootballNewsList(FootballNews footballNews);

    /**
     * 新增足球新闻公告
     * 
     * @param footballNews 足球新闻公告
     * @return 结果
     */
    public int insertFootballNews(FootballNews footballNews);

    /**
     * 修改足球新闻公告
     * 
     * @param footballNews 足球新闻公告
     * @return 结果
     */
    public int updateFootballNews(FootballNews footballNews);

    /**
     * 批量删除足球新闻公告
     * 
     * @param newsIds 需要删除的足球新闻公告主键集合
     * @return 结果
     */
    public int deleteFootballNewsByNewsIds(Long[] newsIds);

    /**
     * 删除足球新闻公告信息
     * 
     * @param newsId 足球新闻公告主键
     * @return 结果
     */
    public int deleteFootballNewsByNewsId(Long newsId);
}
