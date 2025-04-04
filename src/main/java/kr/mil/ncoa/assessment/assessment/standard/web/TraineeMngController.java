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

import kr.mil.ncoa.assessment.assessment.standard.service.TraineeMngService;

@Controller
public class TraineeMngController {
	
	@Resource(name = "assessmentTraineeMngService")
	private TraineeMngService traineeMngService;
	
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	// 과목별 교육샹 관리
	@SuppressWarnings("unchecked")
	@RequestMapping(value ="/assessment/assessment/standard/traineeMng.do")
	public String traineeMng(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			model.addAttribute("loginMessage", "세션이 종료되어 로그인 페이지로 이동합니다.");
			return "login/sessionExpired";
		}
		
		// 메뉴 접속로그 저장
		commonService.insertLogMenu(paramMap);

		// 메뉴정보 selectHakgundanList
		model.addAttribute("menuInfo", CommonUtil.convertMapToJson( paramMap.getMap() ));
	    
	    // 판정방법  리스트 가져오기(AA210)
	    paramMap.put("daeCd", "EE050");
	    ReturnHashMap ipgyoSangtaeMap = commonService.selectCommonCodeList(paramMap);
	    if (ipgyoSangtaeMap != null && ipgyoSangtaeMap.containsKey("resultList")) {
	        model.addAttribute("ipgyoSangtaeList", CommonUtil.convertListToJson((List<Map<String, Object>>) ipgyoSangtaeMap.get("resultList")));
	    }
        
        return "assessment/assessment/standard/traineeMng";
    }
	
	// 학군단 리스트 가져오기
	@RequestMapping(value ="/assessment/assessment/standard/traineeMng/selectHakgundanList.do")
	public @ResponseBody ReturnHashMap selectHakgundanList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = traineeMngService.selectHakgundanList(paramMap);
		return resultMap;
	}
	
	// 평가과목 리스트 가져오기
	@RequestMapping(value ="/assessment/assessment/standard/traineeMng/selectSubjectList.do")
	public @ResponseBody ReturnHashMap selectSubjectList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = traineeMngService.selectSubjectList(paramMap);
		
		return resultMap;
	}
	
	// 과목별 교육생 리스트 가져오기 /assessment/assessment/standard/traineeMng/createSugang.do
	@RequestMapping(value ="/assessment/assessment/standard/traineeMng/selectSugangList.do")
	public @ResponseBody ReturnHashMap selectSugangList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = traineeMngService.selectSugangList(paramMap);
		
		return resultMap;
	}
	
	// 과목별 교육생 리스트 가져오기 
	@RequestMapping(value ="/assessment/assessment/standard/traineeMng/createSugang.do")
		public @ResponseBody ReturnHashMap createSugang(ParamMap paramMap) {
			ReturnHashMap resultMap = new ReturnHashMap();
	
			// 사용자권한 처리
			Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
			if (!isAuthenticated) {
				resultMap.put("resultCode", "-9999");
				resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
				return resultMap;
			}
			
			resultMap = traineeMngService.createSugang(paramMap);
			
			return resultMap;
		}
}
