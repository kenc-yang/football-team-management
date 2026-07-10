package com.ruoyi.system.mapper;

import java.util.List;
import com.ruoyi.system.domain.FootballNews;

/**
 * 足球新闻公告Mapper接口
 * 
 * @author ck
 * @date 2025-12-08
 */
public interface FootballNewsMapper 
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
     * 删除足球新闻公告
     * 
     * @param newsId 足球新闻公告主键
     * @return 结果
     */
    public int deleteFootballNewsByNewsId(Long newsId);

    /**
     * 批量删除足球新闻公告
     * 
     * @param newsIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteFootballNewsByNewsIds(Long[] newsIds);
}
