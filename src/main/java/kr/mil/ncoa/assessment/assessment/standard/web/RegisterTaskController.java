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
import egovframework.rte.psl.dataaccess.util.EgovMap;
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;
import kr.mil.ncoa.assessment.assessment.standard.service.RegisterTaskService;

@Controller
public class RegisterTaskController {
	
	@Resource(name = "assessmentRegisterTaskService")
	private RegisterTaskService registerTaskService;
	
	@Resource(name = "CommonService")
	private CommonService commonService;

	// 평가과목/과제 등록 화면
	@SuppressWarnings("unchecked")
	@RequestMapping(value ="/assessment/assessment/standard/registerTask.do")
	public String registerTask(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {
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
		
		// 판정방법  리스트 가져오기(AA210)
	    paramMap.put("daeCd", "AA210");
	    paramMap.put("sayongYn", "Y");
	    ReturnHashMap panjeongMethodMap = commonService.selectCommonCodeList(paramMap);
	    if (panjeongMethodMap != null && panjeongMethodMap.containsKey("resultList")) {
	        model.addAttribute("panjeongMethodList", CommonUtil.convertListToJson((List<Map<String, Object>>) panjeongMethodMap.get("resultList")));
	    }
        
        return "assessment/assessment/standard/registerTask";
    }
	
	// 평가과목 리스트 가져오기 
	@RequestMapping(value ="/assessment/assessment/standard/registerTask/selectSubjectList.do")
	public @ResponseBody ReturnHashMap selectSubjectList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerTaskService.selectSubjectList(paramMap);
		
		return resultMap;
	}
	
	// 평가과목별 과제 리스트 가져오기
	@RequestMapping(value ="/assessment/assessment/standard/registerTask/selectGwajeList.do")
	public @ResponseBody ReturnHashMap selectGwajeList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerTaskService.selectGwajeList(paramMap);
		
		return resultMap;
	}
		
	// 평가과목 저장
	@RequestMapping(value ="/assessment/assessment/standard/registerTask/saveregisterTask.do")
	public @ResponseBody ReturnHashMap saveRegisterTask(List<Map<String, Object>> paramMapList) {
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

		resultMap = registerTaskService.saveRegisterTask(paramMapList);

		return resultMap;
	}
	
	// 평가과목별 과제목록 저장 
	@RequestMapping(value ="/assessment/assessment/standard/registerTask/saveGwaje.do")
	public @ResponseBody ReturnHashMap saveGwaje(List<Map<String, Object>> paramMapList) {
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

		resultMap = registerTaskService.saveGwaje(paramMapList);

		return resultMap;
	}
	
	// 평가과목 삭제
	@RequestMapping(value ="/assessment/assessment/standard/registerTask/deleteRegisterTask.do")
	public @ResponseBody ReturnHashMap deleteRegisterTask(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerTaskService.deleteRegisterTask(paramMap);
		
		return resultMap;
	}
	
	// 평가과목별 과제 삭제
	@RequestMapping(value ="/assessment/assessment/standard/registerTask/deleteGwaje.do")
	public @ResponseBody ReturnHashMap deleteGwaje(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerTaskService.deleteGwaje(paramMap);
		
		return resultMap;
	}
	// 평가 과목, 과제, 세부과제 복사
	@RequestMapping(value ="/assessment/assessment/standard/registerTask/checkCopyRegisterTask.do")
	public @ResponseBody ReturnHashMap checkCopyRegisterTask(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerTaskService.checkCopyRegisterTask(paramMap);
		
		return resultMap;
	}
		
	// 평가 과목, 과제, 세부과제 복사
	@RequestMapping(value ="/assessment/assessment/standard/registerTask/copyRegisterTask.do")
	public @ResponseBody ReturnHashMap copyRegisterTask(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerTaskService.copyRegisterTask(paramMap);
		
		return resultMap;
	}
}
