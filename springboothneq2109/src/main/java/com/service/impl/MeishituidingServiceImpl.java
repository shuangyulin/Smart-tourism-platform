package com.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.utils.PageUtils;
import com.utils.Query;


import com.dao.MeishituidingDao;
import com.entity.MeishituidingEntity;
import com.service.MeishituidingService;
import com.entity.vo.MeishituidingVO;
import com.entity.view.MeishituidingView;

@Service("meishituidingService")
public class MeishituidingServiceImpl extends ServiceImpl<MeishituidingDao, MeishituidingEntity> implements MeishituidingService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<MeishituidingEntity> page = this.selectPage(
                new Query<MeishituidingEntity>(params).getPage(),
                new EntityWrapper<MeishituidingEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<MeishituidingEntity> wrapper) {
		  Page<MeishituidingView> page =new Query<MeishituidingView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}

    
    @Override
	public List<MeishituidingVO> selectListVO(Wrapper<MeishituidingEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public MeishituidingVO selectVO(Wrapper<MeishituidingEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<MeishituidingView> selectListView(Wrapper<MeishituidingEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public MeishituidingView selectView(Wrapper<MeishituidingEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
