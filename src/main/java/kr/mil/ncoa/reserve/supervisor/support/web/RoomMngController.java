package kr.mil.ncoa.reserve.supervisor.support.web;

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
import kr.mil.ncoa.reserve.supervisor.support.service.*;

@Controller
public class RoomMngController {
	@Resource(name = "reserveRoomMngService")
	private RoomMngService RoomMngService;
	
	@Resource(name = "reserveChargeService")
	private ChargeService ChargeService;
	
	
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	// 숙소배정 화면 
	@SuppressWarnings("unchecked")
	@RequestMapping(value ="/reserve/supervisor/support/roomMng.do")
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
	    paramMap.put("daeCd", "MA040");
	    paramMap.put("sayongYn", "Y");
	    ReturnHashMap chksexMap = commonService.selectCommonCodeList(paramMap);
	    if (chksexMap != null && chksexMap.containsKey("resultList")) {
	        model.addAttribute("chksexList", CommonUtil.convertListToJson((List<Map<String, Object>>) chksexMap.get("resultList")));
	    }
//		ReturnHashMap geonmulGbMap = ChargeService.selectSchengCdList(paramMap);
//		if (geonmulGbMap != null && geonmulGbMap.containsKey("resultList")) {
//			model.addAttribute("geonmulGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) geonmulGbMap.get("resultList") ));
//		}
		
        return "reserve/supervisor/support/roomMng";
    }

	// 숙소배정 리스트 가져오기 
	@RequestMapping(value ="/reserve/supervisor/support/roomMng/selectList1.do")
	public @ResponseBody ReturnHashMap selectList1(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = RoomMngService.selectList1(paramMap);
		
		return resultMap;
	}
		
	
	// 숙소배정 리스트 가져오기 
	@RequestMapping(value ="/reserve/supervisor/support/roomMng/selectList3.do")
	public @ResponseBody ReturnHashMap selectList3(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = RoomMngService.selectList3(paramMap);
		
		return resultMap;
	}
	
	// 평가과목 삭제
	@RequestMapping(value ="/reserve/supervisor/support/roomMng/deleteRoomMng.do")
	public @ResponseBody ReturnHashMap deleteRoomMng(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = RoomMngService.deleteRoomMng(paramMap);
		
		return resultMap;
	}
	
	// 평가과목 삭제
	@RequestMapping(value ="/reserve/supervisor/support/roomMng/deleteRoomMng2.do")
	public @ResponseBody ReturnHashMap deleteRoomMng2(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = RoomMngService.deleteRoomMng2(paramMap);
		
		return resultMap;
	}
	
	
	@RequestMapping(value ="/reserve/supervisor/support/roomMng/saveRoomMng.do")
	public @ResponseBody ReturnHashMap saveRoomMng(List<Map<String, Object>> paramMapList) {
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

		resultMap = RoomMngService.saveRoomMng(paramMapList);

		return resultMap;
	}
	
	@RequestMapping(value ="/reserve/supervisor/support/roomMng/saveRoomMng2.do")
	public @ResponseBody ReturnHashMap saveRoomMng2(List<Map<String, Object>> paramMapList) {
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

		resultMap = RoomMngService.saveRoomMng2(paramMapList);

		return resultMap;
	}
	
}
