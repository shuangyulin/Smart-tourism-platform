package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.MenpiaotuidingEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.MenpiaotuidingVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.MenpiaotuidingView;


/**
 * 门票退订
 *
 * @author 
 * @email 
 * @date 2025-04-03 09:58:23
 */
public interface MenpiaotuidingService extends IService<MenpiaotuidingEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<MenpiaotuidingVO> selectListVO(Wrapper<MenpiaotuidingEntity> wrapper);
   	
   	MenpiaotuidingVO selectVO(@Param("ew") Wrapper<MenpiaotuidingEntity> wrapper);
   	
   	List<MenpiaotuidingView> selectListView(Wrapper<MenpiaotuidingEntity> wrapper);
   	
   	MenpiaotuidingView selectView(@Param("ew") Wrapper<MenpiaotuidingEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<MenpiaotuidingEntity> wrapper);

   	

}

