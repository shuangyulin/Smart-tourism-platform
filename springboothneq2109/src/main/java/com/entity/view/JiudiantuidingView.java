package com.entity.view;

import com.entity.JiudiantuidingEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.utils.EncryptUtil;
 

/**
 * 酒店退订
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2025-04-03 09:58:24
 */
@TableName("jiudiantuiding")
public class JiudiantuidingView  extends JiudiantuidingEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public JiudiantuidingView(){
	}
 
 	public JiudiantuidingView(JiudiantuidingEntity jiudiantuidingEntity){
 	try {
			BeanUtils.copyProperties(this, jiudiantuidingEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}


}
