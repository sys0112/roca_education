package kr.mil.ncoa.assessment.assessment.standard.web;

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
import kr.mil.ncoa.assessment.assessment.standard.service.RegisterTaskInstructorService;

@Controller
public class RegisterTaskInstructorController {

	@Resource(name = "assessmentRegisterTaskInstructorService")
	private RegisterTaskInstructorService registerTaskInstructorService;
	
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	// (교관) 평가과목관리 화면 
	@SuppressWarnings("unchecked")
	@RequestMapping(value = {"/assessment/assessment/standard/registerTaskInstructor.do"})
	public String registerTaskInstructor(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {
		
		
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			model.addAttribute("loginMessage", "세션이 종료되어 로그인 페이지로 이동합니다.");
			return "login/sessionExpired";
		}
		
		// 메뉴 접속로그 저장
		commonService.insertLogMenu(paramMap);

		// 메뉴정보
		model.addAttribute("menuInfo", CommonUtil.convertMapToJson( paramMap.getMap() ));
		
		// 판정방법 리스트 가져오기(AA210)
		paramMap.put("daeCd", "AA210");
		paramMap.put("sayongYn", "Y");
		ReturnHashMap panjeongMethodMap = commonService.selectCommonCodeList(paramMap);
		if (panjeongMethodMap != null && panjeongMethodMap.containsKey("resultList")) {
			model.addAttribute("panjeongMethodList", CommonUtil.convertListToJson( (List<Map<String, Object>>) panjeongMethodMap.get("resultList") ));
		}
		
		return "assessment/assessment/standard/registerTaskInstructor";
	}
	
	// 평가과목 리스트 가져오기 
	@RequestMapping(value ="/assessment/assessment/standard/registerTaskInstructor/selectGaeseolgwamokList.do")
	public @ResponseBody ReturnHashMap selectGaeseolgwamokList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerTaskInstructorService.selectGaeseolgwamokList(paramMap);
		
		return resultMap;
	}
	
	// 평가 등급 리스트 가져오기 
	@RequestMapping(value ="/assessment/assessment/standard/registerTaskInstructor/selectgwamokRankList.do")
	public @ResponseBody ReturnHashMap selectgwamokRankList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerTaskInstructorService.selectgwamokRankList(paramMap);
		
		return resultMap;
	}
	
	// 평가과목별 과제목록 리스트 가져오기 
	@RequestMapping(value ="/assessment/assessment/standard/registerTaskInstructor/selectGwajeList.do")
	public @ResponseBody ReturnHashMap selectGwajeList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerTaskInstructorService.selectGwajeList(paramMap);
		
		return resultMap;
	}
	
	// 평가과목 상세정보 리스트 가져오기 
	@RequestMapping(value ="/assessment/assessment/standard/registerTaskInstructor/selectFormList.do")
	public @ResponseBody ReturnHashMap selectFormList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerTaskInstructorService.selectFormList(paramMap);
		
		return resultMap;
	}
	
	// 평가과목 저장
	@RequestMapping(value ="/assessment/assessment/standard/registerTaskInstructor/saveRegisterTaskInstructor.do")
	public @ResponseBody ReturnHashMap saveRegisterTaskInstructor(ParamMap paramMap, List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();
		System.out.println("-----------------시작------------------------");
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		System.out.println("paramMap : " + paramMap.toString());

		resultMap = registerTaskInstructorService.saveRegisterTaskInstructor(paramMap, paramMapList);

		return resultMap;
	}
	
	// 평가 등급 삭제
	@RequestMapping(value ="/assessment/assessment/standard/registerTaskInstructor/deleteGwamokRank.do")
	public @ResponseBody ReturnHashMap deleteGwamokRank(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerTaskInstructorService.deleteGwamokRank(paramMap);
		
		return resultMap;
	}
	
	// 세부과제 삭제 전 체크
	@RequestMapping(value ="/assessment/assessment/standard/registerTaskInstructor/checkSebuCount.do")
	public @ResponseBody ReturnHashMap checkSebuCount(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerTaskInstructorService.checkSebuCount(paramMap);
		
		return resultMap;
	}
	
	// 세부과제 삭제 
	@RequestMapping(value ="/assessment/assessment/standard/registerTaskInstructor/deleteGwaje.do")
	public @ResponseBody ReturnHashMap deleteGwaje(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerTaskInstructorService.deleteGwaje(paramMap);
		
		return resultMap;
	}
	
	// 과정별 평가과제 및 평가점검표 리스트 가져오기 
	@RequestMapping(value ="/assessment/assessment/standard/registerTaskInstructor/selectCopyRegisterTaskInstructorList.do")
	public @ResponseBody ReturnHashMap selectCopyRegisterTaskInstructorList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerTaskInstructorService.selectCopyRegisterTaskInstructorList(paramMap);
		
		return resultMap;
	}
	
	// 평가과목 저장
	@RequestMapping(value ="/assessment/assessment/standard/registerTaskInstructor/copyRegisterTaskInstructor.do")
	public @ResponseBody ReturnHashMap copyRegisterTaskInstructor(ParamMap paramMap, List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();
		System.out.println("-----------------시작------------------------");
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		System.out.println("paramMap : " + paramMap.toString());

		resultMap = registerTaskInstructorService.copyRegisterTaskInstructor(paramMap, paramMapList);

		return resultMap;
	}
}
