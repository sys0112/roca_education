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

@Controller
public class ScoringMngController {

	@Resource(name = "traininggradeScoringMngService")
	private ScoringMngService ScoringMngService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	@RequestMapping(value = "/assessment/assessment/traininggrade/scoringMng.do")
	public String traininggradeScoringMng(ParamMap paramMap, HttpServletRequest request, HttpSession session,
			ModelMap model) throws Exception {

		// 메뉴 접속로그 저장
		commonService.insertLogMenu(paramMap);

		// 메뉴정보
		model.addAttribute("menuInfo", CommonUtil.convertMapToJson(paramMap.getMap()));
		return "assessment/assessment/traininggrade/scoringMng";
	}

	@RequestMapping(value = "/assessment/assessment/traininggrade/selectScoringMngTitle.do")
	public @ResponseBody ReturnHashMap selectScoringMngTitle(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

//		 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg", "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}

		resultMap = ScoringMngService.selectScoringMngTitle(paramMap);

		return resultMap;
	}

	@RequestMapping(value = "/assessment/assessment/traininggrade/saveScoringMng.do")
	public @ResponseBody ReturnHashMap saveScoringMng(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg", "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		//System.out.println(CommonUtil.mapListToString(paramMapList));
		
		resultMap = ScoringMngService.saveScoringMng(paramMapList);

		return resultMap;
	}
	
	
	@RequestMapping(value = "/assessment/assessment/traininggrade/selectScoreMngModal.do")
	public @ResponseBody ReturnHashMap selectScoreMngModal(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

//		 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg", "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}

		resultMap = ScoringMngService.selectScoreMngModal(paramMap);

		return resultMap;
	}	
	
	@RequestMapping(value = "/assessment/assessment/traininggrade/selectScoreMngModal02.do")
	public @ResponseBody ReturnHashMap selectScoreMngModal02(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

//		 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg", "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}

		resultMap = ScoringMngService.selectScoreMngModal02(paramMap);

		return resultMap;
	}	
	
	@RequestMapping(value = "/assessment/assessment/traininggrade/selectScoreMngModalList.do")
	public @ResponseBody ReturnHashMap selectScoreMngModalList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

//		 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg", "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}

		resultMap = ScoringMngService.selectScoreMngModalList(paramMap);

		return resultMap;
	}		
	
	@RequestMapping(value = "/assessment/assessment/traininggrade/selectScoreMngModalList02.do")
	public @ResponseBody ReturnHashMap selectScoreMngModalList02(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

//		 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg", "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}

		resultMap = ScoringMngService.selectScoreMngModalList02(paramMap);

		return resultMap;
	}	
	
	@RequestMapping(value = "/assessment/assessment/traininggrade/saveScoringMngModal02.do")
	public @ResponseBody ReturnHashMap saveScoringMngModal02(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg", "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		//System.out.println(CommonUtil.mapListToString(paramMapList));
		
		resultMap = ScoringMngService.saveScoringMngModal02(paramMap);

		return resultMap;
	}		
	
	@RequestMapping(value = "/assessment/assessment/traininggrade/saveScoringMngModalList02.do")
	public @ResponseBody ReturnHashMap saveScoringMngModalList02(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg", "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		//System.out.println(CommonUtil.mapListToString(paramMapList));
		
		resultMap = ScoringMngService.saveScoringMngModalList02(paramMapList);

		return resultMap;
	}		
	
	
	@RequestMapping(value = "/assessment/assessment/traininggrade/saveScoringMngModal.do")
	public @ResponseBody ReturnHashMap saveScoringMngModal(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg", "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		//System.out.println(CommonUtil.mapListToString(paramMapList));
		
		resultMap = ScoringMngService.saveScoringMngModal(paramMap);

		return resultMap;
	}	
	
	
	@RequestMapping(value = "/assessment/assessment/traininggrade/saveScoringMngModalList.do")
	public @ResponseBody ReturnHashMap saveScoringMngModalList(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg", "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		//System.out.println(CommonUtil.mapListToString(paramMapList));
		
		resultMap = ScoringMngService.saveScoringMngModalList(paramMapList);

		return resultMap;
	}	
	

}
