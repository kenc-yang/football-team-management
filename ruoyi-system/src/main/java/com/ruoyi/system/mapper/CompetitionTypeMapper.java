package com.ruoyi.system.mapper;

import java.util.List;
import com.ruoyi.system.domain.CompetitionType;

/**
 * 赛事类型Mapper接口
 * 
 * @author ck
 * @date 2025-12-07
 */
public interface CompetitionTypeMapper 
{
    /**
     * 查询赛事类型
     * 
     * @param typeId 赛事类型主键
     * @return 赛事类型
     */
    public CompetitionType selectCompetitionTypeByTypeId(Long typeId);

    /**
     * 查询赛事类型列表
     * 
     * @param competitionType 赛事类型
     * @return 赛事类型集合
     */
    public List<CompetitionType> selectCompetitionTypeList(CompetitionType competitionType);

    /**
     * 新增赛事类型
     * 
     * @param competitionType 赛事类型
     * @return 结果
     */
    public int insertCompetitionType(CompetitionType competitionType);

    /**
     * 修改赛事类型
     * 
     * @param competitionType 赛事类型
     * @return 结果
     */
    public int updateCompetitionType(CompetitionType competitionType);

    /**
     * 删除赛事类型
     * 
     * @param typeId 赛事类型主键
     * @return 结果
     */
    public int deleteCompetitionTypeByTypeId(Long typeId);

    /**
     * 批量删除赛事类型
     * 
     * @param typeIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteCompetitionTypeByTypeIds(Long[] typeIds);
}
