package kr.mil.ncoa.reserve.supervisor.prepareassessment.web;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import javax.ws.rs.ConstrainedTo;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.com.cmm.EgovWebUtil;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;
import kr.mil.ncoa.reserve.supervisor.prepareassessment.service.*;
//import kr.mil.ncoa.reserve.supervisor.support.service.ChargeService;
//import kr.mil.ncoa.reserve.supervisor.support.service.RoomMngService;

@Controller
public class QuestionMngController {
	@Resource(name = "reserveQuestionMngService")
	private QuestionMngService QuestionMngService;
	
//	@Resource(name = "reserveChargeService")
//	private ChargeService ChargeService;
	
	
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	// 숙소배정 화면 
	@SuppressWarnings("unchecked")
	@RequestMapping(value ="/reserve/supervisor/prepareassessment/questionMng.do")
	public String commissionedList(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {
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
		
		// 판정구분 리스트 가져오기(RA010)
		// 판정방법  리스트 가져오기(AA210)
	    paramMap.put("daeCd", "MA130");
	    paramMap.put("sayongYn", "Y");
	    ReturnHashMap chkYuhyeongMap = commonService.selectCommonCodeList(paramMap);
	    if (chkYuhyeongMap != null && chkYuhyeongMap.containsKey("resultList")) {
	        model.addAttribute("chkYuhyeong", CommonUtil.convertListToJson((List<Map<String, Object>>) chkYuhyeongMap.get("resultList")));
	    }
	    
	    paramMap.put("daeCd", "AA120");
	    paramMap.put("sayongYn", "Y");
	    ReturnHashMap chkDapanMap = commonService.selectCommonCodeList(paramMap);
	    if (chkDapanMap != null && chkDapanMap.containsKey("resultList")) {
	        model.addAttribute("chkDapan", CommonUtil.convertListToJson((List<Map<String, Object>>) chkDapanMap.get("resultList")));
	    }
	    
	    paramMap.put("daeCd", "AA130");
	    paramMap.put("sayongYn", "Y");
	    ReturnHashMap chkNanidoMap = commonService.selectCommonCodeList(paramMap);
	    if (chkNanidoMap != null && chkNanidoMap.containsKey("resultList")) {
	        model.addAttribute("chkNanido", CommonUtil.convertListToJson((List<Map<String, Object>>) chkNanidoMap.get("resultList")));
	    }
//		ReturnHashMap geonmulGbMap = ChargeService.selectSchengCdList(paramMap);
//		if (geonmulGbMap != null && geonmulGbMap.containsKey("resultList")) {
//			model.addAttribute("geonmulGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) geonmulGbMap.get("resultList") ));
//		}
		
        return "reserve/supervisor/prepareassessment/questionMng";
	}
	
	// 숙소배정 리스트 가져오기 
	@RequestMapping(value ="/reserve/supervisor/prepareassessment/questionMng/selectGwamokList.do")
	public @ResponseBody ReturnHashMap selectGwamokList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		System.out.println("paramMapgWamok: " + paramMap);
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = QuestionMngService.selectGwamokList(paramMap);
		
		return resultMap;
	}
	
	// 숙소배정 리스트 가져오기 
	@RequestMapping(value ="/reserve/supervisor/prepareassessment/questionMng/selectList1.do")
	public @ResponseBody ReturnHashMap selectList1(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		System.out.println("paramMapgWamok: " + paramMap);
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = QuestionMngService.selectList1(paramMap);
		
		return resultMap;
	}
	
	// 숙소배정 리스트 가져오기 
	@RequestMapping(value ="/reserve/supervisor/prepareassessment/questionMng/selectList2.do")
	public @ResponseBody ReturnHashMap selectList2(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		System.out.println("paramMapgWamok2: " + paramMap);
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = QuestionMngService.selectList2(paramMap);
		
		return resultMap;
	}
	
	// 숙소배정 리스트 가져오기 
	@RequestMapping(value ="/reserve/supervisor/prepareassessment/questionMng/selectList3.do")
	public @ResponseBody ReturnHashMap selectList3(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		System.out.println("paramMapgWamok3: " + paramMap);
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = QuestionMngService.selectList3(paramMap);
		
		return resultMap;
	}
	
	// 숙소배정 리스트 가져오기 
	@RequestMapping(value ="/reserve/supervisor/prepareassessment/questionMng/selectMdList2.do")
	public @ResponseBody ReturnHashMap selectMdList2(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		System.out.println("selectMdList2: " + paramMap);
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = QuestionMngService.selectMdList2(paramMap);
		
		return resultMap;
	}
	// 숙소배정 리스트 가져오기 
		@RequestMapping(value ="/reserve/supervisor/prepareassessment/questionMng/selectMdList3.do")
		public @ResponseBody ReturnHashMap selectMdList3(ParamMap paramMap) {
			ReturnHashMap resultMap = new ReturnHashMap();

			System.out.println("selectMdList3: " + paramMap);
			// 사용자권한 처리
			Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
			if (!isAuthenticated) {
				resultMap.put("resultCode", "-9999");
				resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
				return resultMap;
			}
			
			resultMap = QuestionMngService.selectMdList3(paramMap);
			
			return resultMap;
		}
	
	
}
