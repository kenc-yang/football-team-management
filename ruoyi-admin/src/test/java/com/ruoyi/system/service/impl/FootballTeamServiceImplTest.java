package com.ruoyi.system.service.impl;

import com.ruoyi.system.domain.FootballTeam;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.test.context.ActiveProfiles;

import java.util.Date;

import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

/**
 * 球队保存方法 insertFootballTeam 基本路径覆盖测试
 *
 * 对应报告用例：Test-W-001 ~ Test-W-004
 */
@SpringBootTest
@ActiveProfiles("druid")
public class FootballTeamServiceImplTest
{
    @Autowired
    private FootballTeamServiceImpl footballTeamService;

    /** 测试过程中产生的临时球队ID，用于清理 */
    private Long tempTeamId;

    /**
     * Test-W-001 球队名称为空
     * 路径：teamName 为空 → MyBatis 动态 SQL 跳过该字段 → 触发 NOT NULL 约束
     */
    @Test
    public void testInsertFootballTeam_NameEmpty()
    {
        FootballTeam team = new FootballTeam();
        team.setTeamName(null);
        team.setTeamCode("test_empty_" + System.currentTimeMillis());
        assertThrows(DataIntegrityViolationException.class,
                () -> footballTeamService.insertFootballTeam(team));
    }

    /**
     * Test-W-002 team_code 重复
     * 路径：team_code 已存在 → 触发唯一索引 idx_team_code
     */
    @Test
    public void testInsertFootballTeam_DuplicateTeamCode()
    {
        String dupCode = "dup_test_" + System.currentTimeMillis();
        // 先插入一条
        FootballTeam team1 = new FootballTeam();
        team1.setTeamName("测试球队A");
        team1.setTeamCode(dupCode);
        team1.setHomeStadium("测试主场");
        footballTeamService.insertFootballTeam(team1);
        // 再插入相同 team_code
        FootballTeam team2 = new FootballTeam();
        team2.setTeamName("测试球队B");
        team2.setTeamCode(dupCode);
        team2.setHomeStadium("测试主场");
        assertThrows(DataIntegrityViolationException.class,
                () -> footballTeamService.insertFootballTeam(team2));
    }

    /**
     * Test-W-003 球队名称超长
     * 路径：team_name 超过 varchar(100) 长度限制
     */
    @Test
    public void testInsertFootballTeam_NameTooLong()
    {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < 101; i++)
        {
            sb.append("队");
        }
        FootballTeam team = new FootballTeam();
        team.setTeamName(sb.toString());
        team.setTeamCode("test_long_" + System.currentTimeMillis());
        assertThrows(DataIntegrityViolationException.class,
                () -> footballTeamService.insertFootballTeam(team));
    }

    /**
     * Test-W-004 正常路径
     * 路径：字段合法 → 成功插入 → 返回影响行数 1
     */
    @Test
    public void testInsertFootballTeam_Normal()
    {
        FootballTeam team = new FootballTeam();
        team.setTeamName("测试球队正常_" + System.currentTimeMillis());
        team.setTeamCode("normal_" + System.currentTimeMillis());
        team.setHomeStadium("老特拉福德球场");
        team.setCoach("滕哈格");
        team.setFoundedDate(new Date());
        int result = footballTeamService.insertFootballTeam(team);
        tempTeamId = team.getTeamId();
        assertTrue(result > 0);
    }

    /**
     * 清理测试产生的临时数据，避免污染数据库
     */
    @AfterEach
    public void cleanup()
    {
        if (tempTeamId != null)
        {
            try
            {
                footballTeamService.deleteFootballTeamByTeamId(tempTeamId);
            }
            catch (Exception ignored)
            {
            }
            tempTeamId = null;
        }
    }
}
