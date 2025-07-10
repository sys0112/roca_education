package kr.mil.ncoa.commissioned.commissioned.commissioner.web;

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

import kr.mil.ncoa.commissioned.commissioned.commissioner.service.AppointmentProcessingService;

@Controller
public class AppointmentProcessingController {
	
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	@Resource(name = "commissionedAppointmentProcessingService")
	private AppointmentProcessingService appointmentProcessingService;
	
	@SuppressWarnings("unchecked")
	@RequestMapping(value = {"/commissioned/commissioned/commissioner/appointmentProcessing.do"})
	public String appointmentProcessing(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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
		
		// 판정방법  리스트 가져오기(RA010)
	    paramMap.put("daeCd", "GC010");
	    ReturnHashMap byeonggwaCdMap = commonService.selectCommonCodeList(paramMap);
	    if (byeonggwaCdMap != null && byeonggwaCdMap.containsKey("resultList")) {
	        model.addAttribute("byeonggwaCdList", CommonUtil.convertListToJson((List<Map<String, Object>>) byeonggwaCdMap.get("resultList")));
	    }
		
		// 판정방법  리스트 가져오기(RA010)
	    paramMap.put("daeCd", "RA010");
	    paramMap.put("sayongYn", "Y");
	    ReturnHashMap gwonyeokGbMap = commonService.selectCommonCodeList(paramMap);
	    if (gwonyeokGbMap != null && gwonyeokGbMap.containsKey("resultList")) {
	        model.addAttribute("gwonyeokGbList", CommonUtil.convertListToJson((List<Map<String, Object>>) gwonyeokGbMap.get("resultList")));
	    }
	    
	    // 판정방법  리스트 가져오기(DC010)
	    paramMap.put("daeCd", "DC010");
	    paramMap.put("sayongYn", "Y");
	    paramMap.put("item02", "Y");
	    ReturnHashMap gwajeongGbListMap = commonService.selectCommonCodeList(paramMap);
	    if (gwajeongGbListMap != null && gwajeongGbListMap.containsKey("resultList")) {
	        model.addAttribute("gwajeongGbList", CommonUtil.convertListToJson((List<Map<String, Object>>) gwajeongGbListMap.get("resultList")));
	    }
	    
	    // 최종임관여부 리스트 가져오기(DC060)
 		paramMap.put("daeCd", "DC060");
 		paramMap.put("sayongYn", "Y");
 		paramMap.put("item02", "Y");
 		ReturnHashMap gyeolgwaGbMap = commonService.selectCommonCodeList(paramMap);
 		if (gyeolgwaGbMap != null && gyeolgwaGbMap.containsKey("resultList")) {
 			model.addAttribute("gyeolgwaGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) gyeolgwaGbMap.get("resultList") ));
 		}
		
 		// 확정여부  리스트 가져오기
		List<Map<String, Object>> resultList = new ArrayList<>();
    	// 확정여부 항목 추가
		Map<String, Object> item1 = new HashMap<>();
		item1.put("code", "Y");
		item1.put("name", "대상");
		resultList.add(item1);

		Map<String, Object> item2 = new HashMap<>();
		item2.put("code", "N");
		item2.put("name", "미대상");
		resultList.add(item2);
		model.addAttribute("jeoeYnList", CommonUtil.convertListToJson(resultList));
 		
		// 확정여부  리스트 가져오기
		List<Map<String, Object>> resultList2 = new ArrayList<>();
    	// 확정여부 항목 추가
		Map<String, Object> item3 = new HashMap<>();
		item3.put("code", "");
		item3.put("name", "");
		resultList2.add(item3);
		
		Map<String, Object> item4 = new HashMap<>();
		item4.put("code", "N");
		item4.put("name", "합격");
		resultList2.add(item4);

		Map<String, Object> item5 = new HashMap<>();
		item5.put("code", "N");
		item5.put("name", "불합격");
		resultList2.add(item5);
		model.addAttribute("impyeongRstList", CommonUtil.convertListToJson(resultList2));
		
		return "/commissioned/commissioned/commissioner/appointmentProcessing";
	}
	
	@RequestMapping(value ="/commissioned/commissioned/commissioner/appointmentProcessing/selectHakgundanList.do")
	public @ResponseBody ReturnHashMap selectHakgundanList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = appointmentProcessingService.selectHakgundanList(paramMap);
		
		return resultMap;
	}
	
	@RequestMapping(value ="/commissioned/commissioned/commissioner/appointmentProcessing/selectImgwanList.do")
	public @ResponseBody ReturnHashMap selectImgwanList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = appointmentProcessingService.selectImgwanList(paramMap);
		
		return resultMap;
	}
	
	// 추료처리 전 체크 
	@RequestMapping(value ="/commissioned/commissioned/commissioner/appointmentProcessing/checkImgwan.do")
	public @ResponseBody ReturnHashMap checkImgwan(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = appointmentProcessingService.checkImgwan(paramMap);
		
		return resultMap;
	}
	
	// 대상자 생성 
	@RequestMapping(value ="/commissioned/commissioned/commissioner/appointmentProcessing/saveImgwan.do")
	public @ResponseBody ReturnHashMap saveImgwan(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = appointmentProcessingService.saveImgwan(paramMap);
		
		return resultMap;
	}
}
