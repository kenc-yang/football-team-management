import request from '@/utils/request'

// 查询VIEW列表
export function listRankingck(query) {
  return request({
    url: '/system/rankingck/list',
    method: 'get',
    params: query
  })
}

// 查询VIEW详细
export function getRankingck(teamId) {
  return request({
    url: '/system/rankingck/' + teamId,
    method: 'get'
  })
}

// 新增VIEW
export function addRankingck(data) {
  return request({
    url: '/system/rankingck',
    method: 'post',
    data: data
  })
}

// 修改VIEW
export function updateRankingck(data) {
  return request({
    url: '/system/rankingck',
    method: 'put',
    data: data
  })
}

// 删除VIEW
export function delRankingck(teamId) {
  return request({
    url: '/system/rankingck/' + teamId,
    method: 'delete'
  })
}
