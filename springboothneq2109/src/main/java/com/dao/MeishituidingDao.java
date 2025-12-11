package com.dao;

import com.entity.MeishituidingEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.MeishituidingVO;
import com.entity.view.MeishituidingView;


/**
 * 美食退订
 * 
 * @author 
 * @email 
 * @date 2025-04-03 09:58:23
 */
public interface MeishituidingDao extends BaseMapper<MeishituidingEntity> {
	
	List<MeishituidingVO> selectListVO(@Param("ew") Wrapper<MeishituidingEntity> wrapper);
	
	MeishituidingVO selectVO(@Param("ew") Wrapper<MeishituidingEntity> wrapper);
	
	List<MeishituidingView> selectListView(@Param("ew") Wrapper<MeishituidingEntity> wrapper);

	List<MeishituidingView> selectListView(Pagination page,@Param("ew") Wrapper<MeishituidingEntity> wrapper);

	
	MeishituidingView selectView(@Param("ew") Wrapper<MeishituidingEntity> wrapper);
	

}
