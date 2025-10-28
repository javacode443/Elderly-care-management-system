import { createRouter, createWebHashHistory } from 'vue-router'
import index from '../views'
import home from '../views/pages/home.vue'
import login from '../views/pages/login.vue'
import newsList from '@/views/pages/news/list'
import forumList from '@/views/pages/forum/list'
import laorenList from '@/views/pages/laoren/list'
import laorenDetail from '@/views/pages/laoren/formModel'
import laorenAdd from '@/views/pages/laoren/formAdd'
import laorenRegister from '@/views/pages/laoren/register'
import laorenCenter from '@/views/pages/laoren/center'
import jiankangjianceList from '@/views/pages/jiankangjiance/list'
import jiankangjianceDetail from '@/views/pages/jiankangjiance/formModel'
import jiankangjianceAdd from '@/views/pages/jiankangjiance/formAdd'
import jiankangjianyiList from '@/views/pages/jiankangjianyi/list'
import jiankangjianyiDetail from '@/views/pages/jiankangjianyi/formModel'
import jiankangjianyiAdd from '@/views/pages/jiankangjianyi/formAdd'
import yinshijiluList from '@/views/pages/yinshijilu/list'
import yinshijiluDetail from '@/views/pages/yinshijilu/formModel'
import yinshijiluAdd from '@/views/pages/yinshijilu/formAdd'
import yinshifenxiList from '@/views/pages/yinshifenxi/list'
import yinshifenxiDetail from '@/views/pages/yinshifenxi/formModel'
import yinshifenxiAdd from '@/views/pages/yinshifenxi/formAdd'
import yinshitixingList from '@/views/pages/yinshitixing/list'
import yinshitixingDetail from '@/views/pages/yinshitixing/formModel'
import yinshitixingAdd from '@/views/pages/yinshitixing/formAdd'
import jinjitongzhiList from '@/views/pages/jinjitongzhi/list'
import jinjitongzhiDetail from '@/views/pages/jinjitongzhi/formModel'
import jinjitongzhiAdd from '@/views/pages/jinjitongzhi/formAdd'
import yanglaoyuanList from '@/views/pages/yanglaoyuan/list'
import yanglaoyuanDetail from '@/views/pages/yanglaoyuan/formModel'
import yanglaoyuanAdd from '@/views/pages/yanglaoyuan/formAdd'

const routes = [{
		path: '/',
		redirect: '/index/home'
	},
	{
		path: '/index',
		component: index,
		children: [{
			path: 'home',
			component: home
		}
		, {
			path: 'newsList',
			component: newsList
		}
		, {
			path: 'forumList',
			component: forumList
		}
		, {
			path: 'laorenList',
			component: laorenList
		}, {
			path: 'laorenDetail',
			component: laorenDetail
		}, {
			path: 'laorenAdd',
			component: laorenAdd
		}
		, {
			path: 'laorenCenter',
			component: laorenCenter
		}
		, {
			path: 'jiankangjianceList',
			component: jiankangjianceList
		}, {
			path: 'jiankangjianceDetail',
			component: jiankangjianceDetail
		}, {
			path: 'jiankangjianceAdd',
			component: jiankangjianceAdd
		}
		, {
			path: 'jiankangjianyiList',
			component: jiankangjianyiList
		}, {
			path: 'jiankangjianyiDetail',
			component: jiankangjianyiDetail
		}, {
			path: 'jiankangjianyiAdd',
			component: jiankangjianyiAdd
		}
		, {
			path: 'yinshijiluList',
			component: yinshijiluList
		}, {
			path: 'yinshijiluDetail',
			component: yinshijiluDetail
		}, {
			path: 'yinshijiluAdd',
			component: yinshijiluAdd
		}
		, {
			path: 'yinshifenxiList',
			component: yinshifenxiList
		}, {
			path: 'yinshifenxiDetail',
			component: yinshifenxiDetail
		}, {
			path: 'yinshifenxiAdd',
			component: yinshifenxiAdd
		}
		, {
			path: 'yinshitixingList',
			component: yinshitixingList
		}, {
			path: 'yinshitixingDetail',
			component: yinshitixingDetail
		}, {
			path: 'yinshitixingAdd',
			component: yinshitixingAdd
		}
		, {
			path: 'jinjitongzhiList',
			component: jinjitongzhiList
		}, {
			path: 'jinjitongzhiDetail',
			component: jinjitongzhiDetail
		}, {
			path: 'jinjitongzhiAdd',
			component: jinjitongzhiAdd
		}
		, {
			path: 'yanglaoyuanList',
			component: yanglaoyuanList
		}, {
			path: 'yanglaoyuanDetail',
			component: yanglaoyuanDetail
		}, {
			path: 'yanglaoyuanAdd',
			component: yanglaoyuanAdd
		}
		]
	},
	{
		path: '/login',
		component: login
	}
	,{
		path: '/laorenRegister',
		component: laorenRegister
	}
]

const router = createRouter({
  history: createWebHashHistory(process.env.BASE_URL),
  routes
})

export default router
