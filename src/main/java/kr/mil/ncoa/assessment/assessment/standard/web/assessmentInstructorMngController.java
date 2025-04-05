package kr.mil.ncoa.assessment.assessment.standard.web;

import java.util.HashMap;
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
import egovframework.rte.psl.dataaccess.util.EgovMap;
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;
import kr.mil.ncoa.assessment.assessment.standard.service.assessmentInstructorMngService;

@Controller
public class assessmentInstructorMngController {
	
	@Resource(name = "assessmentInstructorMngService")
	private assessmentInstructorMngService assessmentInstructorMngService;
	
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	// 과목/과제별 교관관리 화면
	@SuppressWarnings("unchecked")
	@RequestMapping(value ="/assessment/assessment/standard/instructorMng.do")
	public String instructorMng(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {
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
		
		// 담당구분  리스트 가져오기(EE100)
	    paramMap.put("daeCd", "EE100");
	    paramMap.put("sayongYn", "Y");
	    ReturnHashMap damdangGbMap = commonService.selectCommonCodeList(paramMap);
	    if (damdangGbMap != null && damdangGbMap.containsKey("resultList")) {
	        model.addAttribute("damdangGbList", CommonUtil.convertListToJson((List<Map<String, Object>>) damdangGbMap.get("resultList")));
	    }
	    // 판정방법  리스트 가져오기(AA210)
	    ReturnHashMap sodaeCdMap = assessmentInstructorMngService.selectSodaeCdlList(paramMap);

	    if (sodaeCdMap != null && sodaeCdMap.containsKey("resultList")) {
	    	List<Map<String, Object>> resultList = (List<Map<String, Object>>) sodaeCdMap.get("resultList");
	    	// 대대 전체 항목 추가
		    Map<String, Object> defaultItem = new HashMap<>();
			defaultItem.put("code", "00000000");
			defaultItem.put("name", "대대 전체");

			resultList.add(0, defaultItem);  // 맨 앞에 추가
			model.addAttribute("sodaeCdList", CommonUtil.convertListToJson(resultList));

	    }
        
        return "assessment/assessment/standard/assessmentInstructorMng";
    }
	
	// 과정별 평가과목 리스트 가져오기 
	@RequestMapping(value ="/assessment/assessment/standard/instructorMng/selectSubjectList.do")
	public @ResponseBody ReturnHashMap selectSubjectList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = assessmentInstructorMngService.selectSubjectList(paramMap);
		
		return resultMap;
	}

	// 대대별 담당교관 리스트 가져오기
	@RequestMapping(value ="/assessment/assessment/standard/instructorMng/selectDamdanglList.do")
	public @ResponseBody ReturnHashMap selectDamdanglList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = assessmentInstructorMngService.selectDamdanglList(paramMap);
		
		return resultMap;
	}
	
	// 대대별 담당교관 목록 저장 
	@RequestMapping(value ="/assessment/assessment/standard/instructorMng/saveInstructorMng.do")
	public @ResponseBody ReturnHashMap saveInstructorMng(List<Map<String, Object>> paramMapList) {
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

		resultMap = assessmentInstructorMngService.saveInstructorMng(paramMapList);

		return resultMap;
	}
	
	// 평가과목별 과제 삭제
	@RequestMapping(value ="/assessment/assessment/standard/instructorMng/deleteInstructorMng.do")
	public @ResponseBody ReturnHashMap deleteInstructorMng(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = assessmentInstructorMngService.deleteInstructorMng(paramMap);
		
		return resultMap;
	}
	
	// 평가 과목, 과제, 세부과제 복사
	@RequestMapping(value ="/assessment/assessment/standard/instructorMng/checkCopyInstructorMng.do")
	public @ResponseBody ReturnHashMap checkCopyRegisterTask(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = assessmentInstructorMngService.checkCopyRegisterTask(paramMap);
		
		return resultMap;
	}
		
	// 평가 과목, 과제, 세부과제 복사
	@RequestMapping(value ="/assessment/assessment/standard/instructorMng/copyInstructorMng.do")
	public @ResponseBody ReturnHashMap copyRegisterTask(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = assessmentInstructorMngService.copyRegisterTask(paramMap);
		
		return resultMap;
	}
}
