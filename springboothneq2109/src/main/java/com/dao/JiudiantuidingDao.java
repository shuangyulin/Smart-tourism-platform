package com.dao;

import com.entity.JiudiantuidingEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.JiudiantuidingVO;
import com.entity.view.JiudiantuidingView;


/**
 * 酒店退订
 * 
 * @author 
 * @email 
 * @date 2025-04-03 09:58:24
 */
public interface JiudiantuidingDao extends BaseMapper<JiudiantuidingEntity> {
	
	List<JiudiantuidingVO> selectListVO(@Param("ew") Wrapper<JiudiantuidingEntity> wrapper);
	
	JiudiantuidingVO selectVO(@Param("ew") Wrapper<JiudiantuidingEntity> wrapper);
	
	List<JiudiantuidingView> selectListView(@Param("ew") Wrapper<JiudiantuidingEntity> wrapper);

	List<JiudiantuidingView> selectListView(Pagination page,@Param("ew") Wrapper<JiudiantuidingEntity> wrapper);

	
	JiudiantuidingView selectView(@Param("ew") Wrapper<JiudiantuidingEntity> wrapper);
	

}
