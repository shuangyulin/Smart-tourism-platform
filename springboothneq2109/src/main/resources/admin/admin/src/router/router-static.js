import Vue from 'vue';
//配置路由
import VueRouter from 'vue-router'
Vue.use(VueRouter);
//1.创建组件
import Index from '@/views/index'
import Home from '@/views/home'
import Login from '@/views/login'
import NotFound from '@/views/404'
import UpdatePassword from '@/views/update-password'
import pay from '@/views/pay'
import register from '@/views/register'
import center from '@/views/center'
	import menpiaoyuding from '@/views/modules/menpiaoyuding/list'
	import meishiyuding from '@/views/modules/meishiyuding/list'
	import lvyouluxian from '@/views/modules/lvyouluxian/list'
	import jingdianleixing from '@/views/modules/jingdianleixing/list'
	import jiudiantuiding from '@/views/modules/jiudiantuiding/list'
	import jingdianxinxi from '@/views/modules/jingdianxinxi/list'
	import meishituiding from '@/views/modules/meishituiding/list'
	import discussmeishixinxi from '@/views/modules/discussmeishixinxi/list'
	import jiudiankefang from '@/views/modules/jiudiankefang/list'
	import storeup from '@/views/modules/storeup/list'
	import menpiaotuiding from '@/views/modules/menpiaotuiding/list'
	import jiudianleixing from '@/views/modules/jiudianleixing/list'
	import discusslvyouluxian from '@/views/modules/discusslvyouluxian/list'
	import yonghu from '@/views/modules/yonghu/list'
	import discussjingdianxinxi from '@/views/modules/discussjingdianxinxi/list'
	import meishixinxi from '@/views/modules/meishixinxi/list'
	import meishileixing from '@/views/modules/meishileixing/list'
	import discussjiudiankefang from '@/views/modules/discussjiudiankefang/list'
	import jiudianyuding from '@/views/modules/jiudianyuding/list'
	import config from '@/views/modules/config/list'


//2.配置路由   注意：名字
export const routes = [{
	path: '/',
	name: '系统首页',
	component: Index,
	children: [{
		// 这里不设置值，是把main作为默认页面
		path: '/',
		name: '系统首页',
		component: Home,
		meta: {icon:'', title:'center', affix: true}
	}, {
		path: '/updatePassword',
		name: '修改密码',
		component: UpdatePassword,
		meta: {icon:'', title:'updatePassword'}
	}, {
		path: '/pay',
		name: '支付',
		component: pay,
		meta: {icon:'', title:'pay'}
	}, {
		path: '/center',
		name: '个人信息',
		component: center,
		meta: {icon:'', title:'center'}
	}
	,{
		path: '/menpiaoyuding',
		name: '门票预订',
		component: menpiaoyuding
	}
	,{
		path: '/meishiyuding',
		name: '美食预订',
		component: meishiyuding
	}
	,{
		path: '/lvyouluxian',
		name: '旅游路线',
		component: lvyouluxian
	}
	,{
		path: '/jingdianleixing',
		name: '景点类型',
		component: jingdianleixing
	}
	,{
		path: '/jiudiantuiding',
		name: '酒店退订',
		component: jiudiantuiding
	}
	,{
		path: '/jingdianxinxi',
		name: '景点信息',
		component: jingdianxinxi
	}
	,{
		path: '/meishituiding',
		name: '美食退订',
		component: meishituiding
	}
	,{
		path: '/discussmeishixinxi',
		name: '美食信息评论',
		component: discussmeishixinxi
	}
	,{
		path: '/jiudiankefang',
		name: '酒店客房',
		component: jiudiankefang
	}
	,{
		path: '/storeup',
		name: '我的收藏',
		component: storeup
	}
	,{
		path: '/menpiaotuiding',
		name: '门票退订',
		component: menpiaotuiding
	}
	,{
		path: '/jiudianleixing',
		name: '酒店类型',
		component: jiudianleixing
	}
	,{
		path: '/discusslvyouluxian',
		name: '旅游路线评论',
		component: discusslvyouluxian
	}
	,{
		path: '/yonghu',
		name: '用户',
		component: yonghu
	}
	,{
		path: '/discussjingdianxinxi',
		name: '景点信息评论',
		component: discussjingdianxinxi
	}
	,{
		path: '/meishixinxi',
		name: '美食信息',
		component: meishixinxi
	}
	,{
		path: '/meishileixing',
		name: '美食类型',
		component: meishileixing
	}
	,{
		path: '/discussjiudiankefang',
		name: '酒店客房评论',
		component: discussjiudiankefang
	}
	,{
		path: '/jiudianyuding',
		name: '酒店预订',
		component: jiudianyuding
	}
	,{
		path: '/config',
		name: '轮播图管理',
		component: config
	}
	]
	},
	{
		path: '/login',
		name: 'login',
		component: Login,
		meta: {icon:'', title:'login'}
	},
	{
		path: '/register',
		name: 'register',
		component: register,
		meta: {icon:'', title:'register'}
	},
	{
		path: '*',
		component: NotFound
	}
]
//3.实例化VueRouter  注意：名字
const router = new VueRouter({
	mode: 'hash',
	/*hash模式改为history*/
	routes // （缩写）相当于 routes: routes
})
const originalPush = VueRouter.prototype.push
//修改原型对象中的push方法
VueRouter.prototype.push = function push(location) {
	return originalPush.call(this, location).catch(err => err)
}
export default router;
