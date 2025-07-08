package kr.mil.ncoa.assessment.cadet.traininggrade.web;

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
import kr.mil.ncoa.assessment.cadet.traininggrade.service.*;
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

@Controller
public class PointMngController {
	
	@Resource(name = "assessmentPointMngService")
	private PointMngService PointMngService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	@RequestMapping(value = "/assessment/cadet/traininggrade/pointMng.do")
	public String assessmentBasicMng(ParamMap paramMap, HttpServletRequest request, HttpSession session,
			ModelMap model) throws Exception {

		// 메뉴 접속로그 저장
		commonService.insertLogMenu(paramMap);

		// 메뉴정보
		model.addAttribute("menuInfo", CommonUtil.convertMapToJson(paramMap.getMap()));
		return "assessment/cadet/traininggrade/pointMng";
	}
	
	@RequestMapping(value = "/assessment/cadet/traininggrade/pointMng/selectSubjectList.do")
	public @ResponseBody ReturnHashMap selectSubjectList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

//		 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg", "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}

		resultMap = PointMngService.selectSubjectList(paramMap);

		return resultMap;
	}
	
	@RequestMapping(value = "/assessment/cadet/traininggrade/pointMng/ssaCheck.do")
	public @ResponseBody ReturnHashMap ssaCheck(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

//		 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg", "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}

		resultMap = PointMngService.ssaCheck(paramMap);

		return resultMap;
	}
	
	@RequestMapping(value = "/assessment/cadet/traininggrade/pointMng/selectFormInwon.do")
	public @ResponseBody ReturnHashMap selectFormInwon(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

//		 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg", "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}

		resultMap = PointMngService.selectFormInwon(paramMap);

		return resultMap;
	}
	
	@RequestMapping(value = "/assessment/cadet/traininggrade/pointMng/selectSubjectList3.do")
	public @ResponseBody ReturnHashMap selectSubjectList3(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

//		 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg", "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}

		resultMap = PointMngService.selectSubjectList3(paramMap);

		return resultMap;
	}
	
	@RequestMapping(value = "/assessment/cadet/traininggrade/pointMng/pointMngOpen.do")
	public @ResponseBody ReturnHashMap pointMngOpen(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg", "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		System.out.println(paramMap);
		
		resultMap = PointMngService.pointMngOpen(paramMap);

		return resultMap;
	}
	
	@RequestMapping(value ="/assessment/cadet/traininggrade/pointMng/saveJeomsu.do")
	public @ResponseBody ReturnHashMap saveJeomsu(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		for(Map<String, Object> paramMap : paramMapList) {
		    System.out.println("paramMap : " + paramMap);
		}

		resultMap = PointMngService.saveJeomsu(paramMapList);

		return resultMap;
	}
	
	@RequestMapping(value ="/assessment/cadet/traininggrade/pointMng/fnJipgye.do")
	public @ResponseBody ReturnHashMap fnJipgye(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		
		resultMap = PointMngService.fnJipgye(paramMap);
		
		return resultMap;
	}
	
	@RequestMapping(value ="/assessment/cadet/traininggrade/pointMng/dataJechul.do")
	public @ResponseBody ReturnHashMap dataJechul(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		
		resultMap = PointMngService.dataJechul(paramMap);
		
		return resultMap;
	}
	
	@RequestMapping(value ="/assessment/cadet/traininggrade/pointMng/deleteJechul.do")
	public @ResponseBody ReturnHashMap deleteJechul(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		
		resultMap = PointMngService.deleteJechul(paramMap);
		
		return resultMap;
	}

}
