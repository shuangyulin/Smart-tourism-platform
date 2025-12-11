package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.JiudiantuidingEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.JiudiantuidingVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.JiudiantuidingView;


/**
 * 酒店退订
 *
 * @author 
 * @email 
 * @date 2025-04-03 09:58:24
 */
public interface JiudiantuidingService extends IService<JiudiantuidingEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<JiudiantuidingVO> selectListVO(Wrapper<JiudiantuidingEntity> wrapper);
   	
   	JiudiantuidingVO selectVO(@Param("ew") Wrapper<JiudiantuidingEntity> wrapper);
   	
   	List<JiudiantuidingView> selectListView(Wrapper<JiudiantuidingEntity> wrapper);
   	
   	JiudiantuidingView selectView(@Param("ew") Wrapper<JiudiantuidingEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<JiudiantuidingEntity> wrapper);

   	

}

