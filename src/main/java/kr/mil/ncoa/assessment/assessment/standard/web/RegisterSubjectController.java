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
import kr.mil.ncoa.assessment.assessment.standard.service.RegisterSubjectService;
import kr.mil.ncoa.supervisor.common.common.service.AnnouncementService;

@Controller
public class RegisterSubjectController {
	
	@Resource(name = "assessmentRegisterSubjectService")
	private RegisterSubjectService registerSubjectService;
	
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	@SuppressWarnings("unchecked")
	@RequestMapping(value ="/assessment/assessment/standard/registerSubject.do")
	public String registerSubject(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {
		
		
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
		
		return "assessment/assessment/standard/registerSubject";
	}
	
	@RequestMapping(value ="/assessment/assessment/standard/selectRegisterSubjectList.do")
	public @ResponseBody ReturnHashMap selectRegisterSubjectList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerSubjectService.selectRegisterSubjectList(paramMap);
		
		return resultMap;
	}

	@RequestMapping(value ="/assessment/assessment/standard/selectRegisterSubjectList2.do")
	public @ResponseBody ReturnHashMap selectRegisterSubjectList2(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerSubjectService.selectRegisterSubjectList2(paramMap);
		
		return resultMap;
	}
	
	// 공지사항 삭제
	@RequestMapping(value ="/assessment/assessment/standard/deleteRegisterSubjectList.do")
	public @ResponseBody ReturnHashMap deleteRegisterSubject(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
     		resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerSubjectService.deleteRegisterSubject(paramMap);
		
		return resultMap;
	}
	
	// 전송
	@RequestMapping(value ="/assessment/assessment/standard/sendRegisterSubjectList.do")
	public @ResponseBody ReturnHashMap sendRegisterSubject(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
			Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
			if (!isAuthenticated) {
				resultMap.put("resultCode", "-9999");
				resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
				return resultMap;
			}
		
			System.out.println("📦 sendRegisterSubject paramMap: " + paramMap);
			System.out.println("📌 year: " + paramMap.get("year"));
			System.out.println("📌 gwajeonggb: " + paramMap.get("gwajeonggb"));
			System.out.println("📌 chasu: " + paramMap.get("chasu"));
			System.out.println("📌 row_GWAMOK_CD: " + paramMap.get("row_GWAMOK_CD"));
			
		if (!paramMap.containsKey("chasu") || paramMap.get("chasu") == null || "".equals(paramMap.get("chasu").toString().trim())) {
		    System.out.println("💥 chasu가 null 혹은 공백이라 기본값으로 설정");
		    paramMap.put("chasu", "0");  // 추천: 숫자 문자열 "0"처럼 넣는 게 더 낫다
		}

		    
		    
		resultMap = registerSubjectService.sendRegisterSubject(paramMap);
		
		return resultMap;
	}
	
	
}
