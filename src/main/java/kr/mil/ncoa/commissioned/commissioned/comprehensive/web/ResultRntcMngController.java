package kr.mil.ncoa.commissioned.commissioned.comprehensive.web;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestPart;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;

import egovframework.com.cmm.util.EgovUserDetailsHelper;
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

import kr.mil.ncoa.commissioned.commissioned.comprehensive.service.ResultRntcMngService;

@Controller
public class ResultRntcMngController {
	
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	@Resource(name = "commissionedResultRntcMngService")
	private ResultRntcMngService resultRntcMngService;
	
	//평가과목 관리 화면 
	@SuppressWarnings("unchecked")
	@RequestMapping(value = {"/commissioned/commissioned/comprehensive/resultRntcMng.do"})
	public String resultRntcMng(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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
	    ReturnHashMap hakgundanMap = resultRntcMngService.selectHakgundanList2();

	    if (hakgundanMap != null && hakgundanMap.containsKey("resultList")) {
	    	List<Map<String, Object>> resultList = (List<Map<String, Object>>) hakgundanMap.get("resultList");
			model.addAttribute("hakgundanList", CommonUtil.convertListToJson(resultList));
	    }
	    
	    // 판정방법  리스트 가져오기(AA210)
	    paramMap.put("daeCd", "GC110");
	    paramMap.put("sayongYn", "Y");
	    ReturnHashMap panjeongGbMap = commonService.selectCommonCodeList(paramMap);
	    if (panjeongGbMap != null && panjeongGbMap.containsKey("resultList")) {
	        model.addAttribute("panjeongGbList", CommonUtil.convertListToJson((List<Map<String, Object>>) panjeongGbMap.get("resultList")));
	    }
		
		return "/commissioned/commissioned/comprehensive/resultRntcMng";
	}
	
	// 
	@RequestMapping(value ="/commissioned/commissioned/comprehensive/resultRntcMng/selectHakgundanList.do")
	public @ResponseBody ReturnHashMap selectHakgundanList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = resultRntcMngService.selectHakgundanList(paramMap);
		
		return resultMap;
	}
	//  
	@RequestMapping(value ="/commissioned/commissioned/comprehensive/resultRntcMng/selectSubjectList.do")
	public @ResponseBody ReturnHashMap selectSubjectList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = resultRntcMngService.selectSubjectList(paramMap);
		return resultMap;
	}
	
	@RequestMapping(value ="/commissioned/commissioned/comprehensive/resultRntcMng/selectGwonyeokDaesangList.do")
	public @ResponseBody ReturnHashMap selectGwonyeokDaesangList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = resultRntcMngService.selectGwonyeokDaesangList(paramMap);
		return resultMap;
	}
	
	@RequestMapping(value ="/commissioned/commissioned/comprehensive/resultRntcMng/selectImResultList.do")
	public @ResponseBody ReturnHashMap selectImResultList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = resultRntcMngService.selectImResultList(paramMap);
		return resultMap;
	}
}
