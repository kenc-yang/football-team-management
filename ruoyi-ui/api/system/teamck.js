import request from '@/utils/request'

// 查询球队信息列表
export function listTeamck(query) {
  return request({
    url: '/system/teamck/list',
    method: 'get',
    params: query
  })
}

// 查询球队信息详细
export function getTeamck(teamId) {
  return request({
    url: '/system/teamck/' + teamId,
    method: 'get'
  })
}

// 新增球队信息
export function addTeamck(data) {
  return request({
    url: '/system/teamck',
    method: 'post',
    data: data
  })
}

// 修改球队信息
export function updateTeamck(data) {
  return request({
    url: '/system/teamck',
    method: 'put',
    data: data
  })
}

// 删除球队信息
export function delTeamck(teamId) {
  return request({
    url: '/system/teamck/' + teamId,
    method: 'delete'
  })
}
