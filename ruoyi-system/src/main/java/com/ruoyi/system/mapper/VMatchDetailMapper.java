package com.ruoyi.system.mapper;

import java.util.List;
import com.ruoyi.system.domain.VMatchDetail;

/**
 * VIEWMapper接口
 * 
 * @author ck
 * @date 2025-12-07
 */
public interface VMatchDetailMapper 
{
    /**
     * 查询VIEW
     * 
     * @param matchId VIEW主键
     * @return VIEW
     */
    public VMatchDetail selectVMatchDetailByMatchId(Long matchId);

    /**
     * 查询VIEW列表
     * 
     * @param vMatchDetail VIEW
     * @return VIEW集合
     */
    public List<VMatchDetail> selectVMatchDetailList(VMatchDetail vMatchDetail);

    /**
     * 新增VIEW
     * 
     * @param vMatchDetail VIEW
     * @return 结果
     */
    public int insertVMatchDetail(VMatchDetail vMatchDetail);

    /**
     * 修改VIEW
     * 
     * @param vMatchDetail VIEW
     * @return 结果
     */
    public int updateVMatchDetail(VMatchDetail vMatchDetail);

    /**
     * 删除VIEW
     * 
     * @param matchId VIEW主键
     * @return 结果
     */
    public int deleteVMatchDetailByMatchId(Long matchId);

    /**
     * 批量删除VIEW
     * 
     * @param matchIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteVMatchDetailByMatchIds(Long[] matchIds);
}
