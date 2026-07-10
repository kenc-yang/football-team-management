import request from '@/utils/request'

// 查询球员详细信息列表
export function listDetailck(query) {
  return request({
    url: '/system/player/list',
    method: 'get',
    params: query
  })
}

// 查询球员详细信息详细
export function getDetailck(playerId) {
  return request({
    url: '/system/player/' + playerId,
    method: 'get'
  })
}

// 新增球员详细信息
export function addDetailck(data) {
  return request({
    url: '/system/player/detailck',
    method: 'post',
    data: data
  })
}

// 修改球员详细信息
export function updateDetailck(data) {
  return request({
    url: '/system/player',
    method: 'put',
    data: data
  })
}

// 删除球员详细信息
export function delDetailck(playerId) {
  return request({
    url: '/system/player/' + playerId,
    method: 'delete'
  })
}
