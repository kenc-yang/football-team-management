package com.ruoyi.system.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.FootballNewsMapper;
import com.ruoyi.system.domain.FootballNews;
import com.ruoyi.system.service.IFootballNewsService;

/**
 * 足球新闻公告Service业务层处理
 * 
 * @author ck
 * @date 2025-12-08
 */
@Service
public class FootballNewsServiceImpl implements IFootballNewsService 
{
    @Autowired
    private FootballNewsMapper footballNewsMapper;

    /**
     * 查询足球新闻公告
     * 
     * @param newsId 足球新闻公告主键
     * @return 足球新闻公告
     */
    @Override
    public FootballNews selectFootballNewsByNewsId(Long newsId)
    {
        return footballNewsMapper.selectFootballNewsByNewsId(newsId);
    }

    /**
     * 查询足球新闻公告列表
     * 
     * @param footballNews 足球新闻公告
     * @return 足球新闻公告
     */
    @Override
    public List<FootballNews> selectFootballNewsList(FootballNews footballNews)
    {
        return footballNewsMapper.selectFootballNewsList(footballNews);
    }

    /**
     * 新增足球新闻公告
     * 
     * @param footballNews 足球新闻公告
     * @return 结果
     */
    @Override
    public int insertFootballNews(FootballNews footballNews)
    {
        footballNews.setCreateTime(DateUtils.getNowDate());
        return footballNewsMapper.insertFootballNews(footballNews);
    }

    /**
     * 修改足球新闻公告
     * 
     * @param footballNews 足球新闻公告
     * @return 结果
     */
    @Override
    public int updateFootballNews(FootballNews footballNews)
    {
        footballNews.setUpdateTime(DateUtils.getNowDate());
        return footballNewsMapper.updateFootballNews(footballNews);
    }

    /**
     * 批量删除足球新闻公告
     * 
     * @param newsIds 需要删除的足球新闻公告主键
     * @return 结果
     */
    @Override
    public int deleteFootballNewsByNewsIds(Long[] newsIds)
    {
        return footballNewsMapper.deleteFootballNewsByNewsIds(newsIds);
    }

    /**
     * 删除足球新闻公告信息
     * 
     * @param newsId 足球新闻公告主键
     * @return 结果
     */
    @Override
    public int deleteFootballNewsByNewsId(Long newsId)
    {
        return footballNewsMapper.deleteFootballNewsByNewsId(newsId);
    }
}
