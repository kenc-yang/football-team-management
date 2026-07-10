import request from '@/utils/request'

// 查询球员比赛数据列表
export function listStatsck(query) {
  return request({
    url: '/system/statsck/list',
    method: 'get',
    params: query
  })
}

// 查询球员比赛数据详细
export function getStatsck(statId) {
  return request({
    url: '/system/statsck/' + statId,
    method: 'get'
  })
}

// 新增球员比赛数据
export function addStatsck(data) {
  return request({
    url: '/system/statsck',
    method: 'post',
    data: data
  })
}

// 修改球员比赛数据
export function updateStatsck(data) {
  return request({
    url: '/system/statsck',
    method: 'put',
    data: data
  })
}

// 删除球员比赛数据
export function delStatsck(statId) {
  return request({
    url: '/system/statsck/' + statId,
    method: 'delete'
  })
}
