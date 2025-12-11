package com.dao;

import com.entity.MenpiaotuidingEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.MenpiaotuidingVO;
import com.entity.view.MenpiaotuidingView;


/**
 * 门票退订
 * 
 * @author 
 * @email 
 * @date 2025-04-03 09:58:23
 */
public interface MenpiaotuidingDao extends BaseMapper<MenpiaotuidingEntity> {
	
	List<MenpiaotuidingVO> selectListVO(@Param("ew") Wrapper<MenpiaotuidingEntity> wrapper);
	
	MenpiaotuidingVO selectVO(@Param("ew") Wrapper<MenpiaotuidingEntity> wrapper);
	
	List<MenpiaotuidingView> selectListView(@Param("ew") Wrapper<MenpiaotuidingEntity> wrapper);

	List<MenpiaotuidingView> selectListView(Pagination page,@Param("ew") Wrapper<MenpiaotuidingEntity> wrapper);

	
	MenpiaotuidingView selectView(@Param("ew") Wrapper<MenpiaotuidingEntity> wrapper);
	

}
