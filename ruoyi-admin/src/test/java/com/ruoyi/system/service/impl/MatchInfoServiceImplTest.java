package com.ruoyi.system.service.impl;

import com.ruoyi.system.domain.MatchInfo;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.context.ActiveProfiles;

import java.util.List;

import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

/**
 * 比赛列表查询方法 selectMatchInfoList 判定覆盖测试
 *
 * 对应报告用例：Test-W-010 ~ Test-W-013
 *
 * 判定条件：
 *   判定A：competitionType != null and competitionType != ''
 *   判定B：stadium != null and stadium != ''
 *
 * 覆盖组合：
 *   FF：两者均不填  → Test-W-010
 *   TF：仅填 competitionType → Test-W-011
 *   FT：仅填 stadium → Test-W-012
 *   TT：两者均填 → Test-W-013
 */
@SpringBootTest
@ActiveProfiles("druid")
public class MatchInfoServiceImplTest
{
    @Autowired
    private MatchInfoServiceImpl matchInfoService;

    /**
     * Test-W-010 无筛选条件（FF）
     * 路径：competitionType=null, stadium=null → 两个 <if> 均不生效 → 全表查询
     */
    @Test
    public void testSelectMatchInfoList_NoFilter()
    {
        MatchInfo query = new MatchInfo();
        List<MatchInfo> list = matchInfoService.selectMatchInfoList(query);
        assertNotNull(list, "查询结果不应为 null");
        assertFalse(list.isEmpty(), "无筛选条件应返回比赛记录");
        // 全表查询应返回所有比赛记录，数量至少大于1
        assertTrue(list.size() > 1, "无筛选条件应返回多条比赛记录");
    }

    /**
     * Test-W-011 按赛事类型筛选（TF）
     * 路径：competitionType='英超联赛', stadium=null → 仅第一个 <if> 生效
     */
    @Test
    public void testSelectMatchInfoList_FilterByCompetitionType()
    {
        MatchInfo query = new MatchInfo();
        query.setCompetitionType("英超联赛");
        List<MatchInfo> list = matchInfoService.selectMatchInfoList(query);
        assertNotNull(list, "查询结果不应为 null");
        assertFalse(list.isEmpty(), "按英超联赛筛选应返回记录");
        // 验证返回的所有记录均满足筛选条件
        for (MatchInfo match : list)
        {
            assertTrue("英超联赛".equals(match.getCompetitionType()),
                    "返回记录的赛事类型应为英超联赛");
        }
    }

    /**
     * Test-W-012 按场馆筛选（FT）
     * 路径：competitionType=null, stadium='安菲尔德球场' → 仅第二个 <if> 生效
     */
    @Test
    public void testSelectMatchInfoList_FilterByStadium()
    {
        MatchInfo query = new MatchInfo();
        query.setStadium("安菲尔德球场");
        List<MatchInfo> list = matchInfoService.selectMatchInfoList(query);
        assertNotNull(list, "查询结果不应为 null");
        assertFalse(list.isEmpty(), "按安菲尔德球场筛选应返回记录");
        // 验证返回的所有记录均满足筛选条件
        for (MatchInfo match : list)
        {
            assertTrue("安菲尔德球场".equals(match.getStadium()),
                    "返回记录的比赛场馆应为安菲尔德球场");
        }
    }

    /**
     * Test-W-013 双重筛选（TT）
     * 路径：competitionType='英超联赛', stadium='安菲尔德球场' → 两个 <if> 均生效
     */
    @Test
    public void testSelectMatchInfoList_FilterByBoth()
    {
        MatchInfo query = new MatchInfo();
        query.setCompetitionType("英超联赛");
        query.setStadium("安菲尔德球场");
        List<MatchInfo> list = matchInfoService.selectMatchInfoList(query);
        assertNotNull(list, "查询结果不应为 null");
        assertFalse(list.isEmpty(), "双重筛选应返回满足条件的记录");
        // 验证返回的所有记录均同时满足两个筛选条件
        for (MatchInfo match : list)
        {
            assertTrue("英超联赛".equals(match.getCompetitionType()),
                    "返回记录的赛事类型应为英超联赛");
            assertTrue("安菲尔德球场".equals(match.getStadium()),
                    "返回记录的比赛场馆应为安菲尔德球场");
        }
    }
}
