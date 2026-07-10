package com.ruoyi.system.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.CompetitionTypeMapper;
import com.ruoyi.system.domain.CompetitionType;
import com.ruoyi.system.service.ICompetitionTypeService;

/**
 * 赛事类型Service业务层处理
 * 
 * @author ck
 * @date 2025-12-07
 */
@Service
public class CompetitionTypeServiceImpl implements ICompetitionTypeService 
{
    @Autowired
    private CompetitionTypeMapper competitionTypeMapper;

    /**
     * 查询赛事类型
     * 
     * @param typeId 赛事类型主键
     * @return 赛事类型
     */
    @Override
    public CompetitionType selectCompetitionTypeByTypeId(Long typeId)
    {
        return competitionTypeMapper.selectCompetitionTypeByTypeId(typeId);
    }

    /**
     * 查询赛事类型列表
     * 
     * @param competitionType 赛事类型
     * @return 赛事类型
     */
    @Override
    public List<CompetitionType> selectCompetitionTypeList(CompetitionType competitionType)
    {
        return competitionTypeMapper.selectCompetitionTypeList(competitionType);
    }

    /**
     * 新增赛事类型
     * 
     * @param competitionType 赛事类型
     * @return 结果
     */
    @Override
    public int insertCompetitionType(CompetitionType competitionType)
    {
        competitionType.setCreateTime(DateUtils.getNowDate());
        return competitionTypeMapper.insertCompetitionType(competitionType);
    }

    /**
     * 修改赛事类型
     * 
     * @param competitionType 赛事类型
     * @return 结果
     */
    @Override
    public int updateCompetitionType(CompetitionType competitionType)
    {
        competitionType.setUpdateTime(DateUtils.getNowDate());
        return competitionTypeMapper.updateCompetitionType(competitionType);
    }

    /**
     * 批量删除赛事类型
     * 
     * @param typeIds 需要删除的赛事类型主键
     * @return 结果
     */
    @Override
    public int deleteCompetitionTypeByTypeIds(Long[] typeIds)
    {
        return competitionTypeMapper.deleteCompetitionTypeByTypeIds(typeIds);
    }

    /**
     * 删除赛事类型信息
     * 
     * @param typeId 赛事类型主键
     * @return 结果
     */
    @Override
    public int deleteCompetitionTypeByTypeId(Long typeId)
    {
        return competitionTypeMapper.deleteCompetitionTypeByTypeId(typeId);
    }
}
