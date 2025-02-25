package kr.mil.ncoa.common.menu.web;

import javax.annotation.Resource;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.com.cmm.util.EgovUserDetailsHelper;
import kr.mil.ncoa.common.menu.service.CommonMenuService;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

@Controller
public class MenuController {

	@Resource(name = "CommonMenuService")
	private CommonMenuService commonMenuService;
	
	// 사용가능 Top Menu 가져오기
	@RequestMapping(value ="/menu/selectMenuTop.do")
	public @ResponseBody ReturnHashMap selectMenuTop(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = commonMenuService.selectMenuTop(paramMap);
		
		return resultMap;
	}
	
	// Left Menu 가져오기
	@RequestMapping(value ="/menu/selectMenuLeft.do")
	public @ResponseBody ReturnHashMap selectMenuLeft(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = commonMenuService.selectMenuLeft(paramMap);
		
		return resultMap;
	}

}
