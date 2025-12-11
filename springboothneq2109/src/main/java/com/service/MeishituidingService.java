package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.MeishituidingEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.MeishituidingVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.MeishituidingView;


/**
 * 美食退订
 *
 * @author 
 * @email 
 * @date 2025-04-03 09:58:23
 */
public interface MeishituidingService extends IService<MeishituidingEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<MeishituidingVO> selectListVO(Wrapper<MeishituidingEntity> wrapper);
   	
   	MeishituidingVO selectVO(@Param("ew") Wrapper<MeishituidingEntity> wrapper);
   	
   	List<MeishituidingView> selectListView(Wrapper<MeishituidingEntity> wrapper);
   	
   	MeishituidingView selectView(@Param("ew") Wrapper<MeishituidingEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<MeishituidingEntity> wrapper);

   	

}

