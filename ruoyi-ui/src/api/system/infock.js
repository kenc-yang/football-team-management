import request from '@/utils/request'

// 查询比赛信息列表
export function listInfock(query) {
  return request({
    url: '/system/infock/list',
    method: 'get',
    params: query
  })
}

// 查询比赛信息详细
export function getInfock(matchId) {
  return request({
    url: '/system/infock/' + matchId,
    method: 'get'
  })
}

// 新增比赛信息
export function addInfock(data) {
  return request({
    url: '/system/infock',
    method: 'post',
    data: data
  })
}

// 修改比赛信息
export function updateInfock(data) {
  return request({
    url: '/system/infock',
    method: 'put',
    data: data
  })
}

// 删除比赛信息
export function delInfock(matchId) {
  return request({
    url: '/system/infock/' + matchId,
    method: 'delete'
  })
}
