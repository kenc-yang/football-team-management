import request from '@/utils/request'

// 查询赛事类型列表
export function listTypeck(query) {
  return request({
    url: '/system/typeck/list',
    method: 'get',
    params: query
  })
}

// 查询赛事类型详细
export function getTypeck(typeId) {
  return request({
    url: '/system/typeck/' + typeId,
    method: 'get'
  })
}

// 新增赛事类型
export function addTypeck(data) {
  return request({
    url: '/system/typeck',
    method: 'post',
    data: data
  })
}

// 修改赛事类型
export function updateTypeck(data) {
  return request({
    url: '/system/typeck',
    method: 'put',
    data: data
  })
}

// 删除赛事类型
export function delTypeck(typeId) {
  return request({
    url: '/system/typeck/' + typeId,
    method: 'delete'
  })
}
