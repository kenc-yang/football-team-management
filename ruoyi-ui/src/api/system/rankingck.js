import request from '@/utils/request'

// 查询球队积分排名列表
export function listRankingck(query) {
  return request({
    url: '/system/rankingck/list',
    method: 'get',
    params: query
  })
}

// 查询球队积分排名详细
export function getRankingck(rankingId) {
  return request({
    url: '/system/rankingck/' + rankingId,
    method: 'get'
  })
}

// 新增球队积分排名
export function addRankingck(data) {
  return request({
    url: '/system/rankingck',
    method: 'post',
    data: data
  })
}

// 修改球队积分排名
export function updateRankingck(data) {
  return request({
    url: '/system/rankingck',
    method: 'put',
    data: data
  })
}

// 删除球队积分排名
export function delRankingck(rankingId) {
  return request({
    url: '/system/rankingck/' + rankingId,
    method: 'delete'
  })
}
