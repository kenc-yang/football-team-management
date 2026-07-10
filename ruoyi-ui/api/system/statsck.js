import request from '@/utils/request'

// 查询VIEW列表
export function listStatsck(query) {
  return request({
    url: '/system/statsck/list',
    method: 'get',
    params: query
  })
}

// 查询VIEW详细
export function getStatsck(playerId) {
  return request({
    url: '/system/statsck/' + playerId,
    method: 'get'
  })
}

// 新增VIEW
export function addStatsck(data) {
  return request({
    url: '/system/statsck',
    method: 'post',
    data: data
  })
}

// 修改VIEW
export function updateStatsck(data) {
  return request({
    url: '/system/statsck',
    method: 'put',
    data: data
  })
}

// 删除VIEW
export function delStatsck(playerId) {
  return request({
    url: '/system/statsck/' + playerId,
    method: 'delete'
  })
}
