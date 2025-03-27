package kr.mil.ncoa.assessment.assessment.traininggrade.web;

import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.com.cmm.util.EgovUserDetailsHelper;
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;
import kr.mil.ncoa.assessment.assessment.traininggrade.service.*;
import kr.mil.ncoa.supervisor.common.common.service.AnnouncementService;

@Controller
public class BasicMngController {
	
	@Resource(name = "traininggradeBasicMngService")
	private BasicMngService BasicMngService;
	
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	
	@RequestMapping(value ="/assessment/assessment/traininggrade/basicMng.do")
	public String traininggradeBasicMng(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {
		
		
		// 메뉴 접속로그 저장
		commonService.insertLogMenu(paramMap);
		

		// 메뉴정보
		model.addAttribute("menuInfo", CommonUtil.convertMapToJson( paramMap.getMap() ));
		
		return "assessment/assessment/traininggrade/basicMng";
	}
	
	@RequestMapping(value ="/assessment/assessment/traininggrade/selectYearChoice.do")
	public @ResponseBody ReturnHashMap selectYearChoice(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		resultMap = BasicMngService.selectYearChoice(paramMap);
		return resultMap;
	}	
	
	@RequestMapping(value ="/assessment/assessment/traininggrade/selectGwajeongChoice.do")
	public @ResponseBody ReturnHashMap selectGwajeongChoice(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		resultMap = BasicMngService.selectGwajeongChoice(paramMap);
		return resultMap;
	}	
	
	@RequestMapping(value ="/assessment/assessment/traininggrade/selectHunryeonChasuChoice.do")
	public @ResponseBody ReturnHashMap selectHunryeonChasuChoice(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		resultMap = BasicMngService.selectHunryeonChasuChoice(paramMap);
		return resultMap;
	}		
	

	@RequestMapping(value ="/assessment/assessment/traininggrade/selectBasicMngList.do")
	public @ResponseBody ReturnHashMap selectBasicMngList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

//		 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = BasicMngService.selectBasicMngList(paramMap);
		
		return resultMap;
	}

	/*
	@RequestMapping(value ="/assessment/assessment/traininggrade/selectBasicMngList2.do")
	public @ResponseBody ReturnHashMap selectBasicMngList2(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
//		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
//		if (!isAuthenticated) {
//			resultMap.put("resultCode", "-9999");
//			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
//			return resultMap;
//		}
		
//		resultMap = BasicMngService.selectBasicMngList2(paramMap);
		
		return resultMap;
	}
	*/	
	
	// 공지사항 삭제
	@RequestMapping(value ="/assessment/assessment/traininggrade/deleteBasicMng.do")
	public @ResponseBody ReturnHashMap deleteBasicMng(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = BasicMngService.deleteBasicMng(paramMap);
		
		return resultMap;
	}
	
	// 전송
//	@RequestMapping(value ="/assessment/assessment/traininggrade/saveBasicMngList.do")
//	public @ResponseBody ReturnHashMap sendBasicMng(ParamMap paramMap) {
//		ReturnHashMap resultMap = new ReturnHashMap();
//
//		// 사용자권한 처리
//			Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
//			if (!isAuthenticated) {
//				resultMap.put("resultCode", "-9999");
//				resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
//				return resultMap;
//			}
//		
//		resultMap = BasicMngService.saveBasicMng(paramMap);
//		
//		return resultMap;
//	}
	
	@RequestMapping(value ="/assessment/assessment/traininggrade/insertBatchMng.do")
	public @ResponseBody ReturnHashMap insertBatchMng(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = BasicMngService.insertBatchMng(paramMap);

		return resultMap;
	}		
	
	@RequestMapping(value ="/assessment/assessment/traininggrade/haveJucha.do")
	public @ResponseBody ReturnHashMap saveBasicMng(Map paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = BasicMngService.countJucha(paramMap);

		return resultMap;
	}		
	
	@RequestMapping(value ="/assessment/assessment/traininggrade/saveBasicMng.do")
	public @ResponseBody ReturnHashMap saveBasicMng(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = BasicMngService.saveBasicMng(paramMapList);

		return resultMap;
	}	
	
}
