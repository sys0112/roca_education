package kr.mil.ncoa.reserve.supervisor.support.web;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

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
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.core.type.TypeReference;

@Controller
public class FormroomController {
	@Resource(name = "reserveFormroomService")
	private FormroomService FormroomService;
	
	@Resource(name = "reserveChargeService")
	private ChargeService ChargeService;
	
	
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	// 숙소배정 화면 
	@SuppressWarnings("unchecked")
	@RequestMapping(value ="/reserve/supervisor/support/formroom.do")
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
//		paramMap.put("daeCd", "MA110");
//		paramMap.put("sayongYn", "Y");
		// 판정방법  리스트 가져오기(AA210)
	    paramMap.put("daeCd", "CS180");
	    paramMap.put("sayongYn", "Y");
	    ReturnHashMap chksexMap = commonService.selectCommonCodeList(paramMap);
	    if (chksexMap != null && chksexMap.containsKey("resultList")) {
	        model.addAttribute("chksexList", CommonUtil.convertListToJson((List<Map<String, Object>>) chksexMap.get("resultList")));
	    }
		ReturnHashMap geonmulGbMap = ChargeService.selectSGeonmulCdList(paramMap);
		if (geonmulGbMap != null && geonmulGbMap.containsKey("resultList")) {
			model.addAttribute("geonmulGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) geonmulGbMap.get("resultList") ));
		}
		
        return "reserve/supervisor/support/formroom";
    }
	
	// 숙소배정 리스트 가져오기 
	@RequestMapping(value ="/reserve/supervisor/support/formroom/selectList1.do")
	public @ResponseBody ReturnHashMap selectList1(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = FormroomService.selectList1(paramMap);
		
		return resultMap;
	}
	
	// 숙소배정 리스트 가져오기 
	@RequestMapping(value ="/reserve/supervisor/support/formroom/selectBaejgList1.do")
	public @ResponseBody ReturnHashMap selectBaejgList1(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = FormroomService.selectBaejgList1(paramMap);
		
		return resultMap;
	}
	
	// 숙소배정 리스트 가져오기 
	@RequestMapping(value ="/reserve/supervisor/support/formroom/selectBaejgList2.do")
	public @ResponseBody ReturnHashMap selectBaejgList2(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = FormroomService.selectBaejgList2(paramMap);
		
		return resultMap;
	}
	
	// 숙소배정 폼 리스트 가져오기 
	@RequestMapping(value ="/reserve/supervisor/support/formroom/selectForm1.do")
	public @ResponseBody ReturnHashMap selectForm1(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = FormroomService.selectForm1(paramMap);
		
		return resultMap;
	}
	
	// 숙소배정 선택 모달 폼 리스트 가져오기 
	@RequestMapping(value ="/reserve/supervisor/support/formroom/selectFormData.do")
	public @ResponseBody ReturnHashMap selectFormData(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = FormroomService.selectFormData(paramMap);
		
		return resultMap;
	}
	
	// 숙소배정 선택 모달 리스트1 가져오기 
	@RequestMapping(value ="/reserve/supervisor/support/formroom/selectSincheongList1.do")
	public @ResponseBody ReturnHashMap selectSincheongList1(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		System.out.println("paramMap11221: " + paramMap);
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = FormroomService.selectSincheongList1(paramMap);
		
		return resultMap;
	}
	
	// 숙소배정 선택 모달 리스트1 가져오기 
	@RequestMapping(value ="/reserve/supervisor/support/formroom/selectSincheongList2.do")
	public @ResponseBody ReturnHashMap selectSincheongList2(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		System.out.println("paramMap11221: " + paramMap);
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = FormroomService.selectSincheongList2(paramMap);
		
		return resultMap;
	}
	
	// 숙소배정 선택 모달 리스트1 가져오기 
	@RequestMapping(value ="/reserve/supervisor/support/formroom/checkBaeJ1.do")
	public @ResponseBody ReturnHashMap checkBaeJ1(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		System.out.println("paramMap11221: " + paramMap);
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = FormroomService.checkBaeJ1(paramMap);
		
		return resultMap;
	}

	
	// 숙소배정취소 버튼 가져오기 
	@RequestMapping(value ="/reserve/supervisor/support/formroom/updateCancelBea.do")
	public @ResponseBody ReturnHashMap updateCancelBea(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		
		resultMap = FormroomService.updateCancelBea(paramMap);
		
		return resultMap;
	}
	
	// 숙소배정 버튼 가져오기 
	@RequestMapping(value ="/reserve/supervisor/support/formroom/updateBea.do")
	public @ResponseBody ReturnHashMap updateBea(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		
		resultMap = FormroomService.updateBea(paramMap);
		
		return resultMap;
	}
	
	//관리비 계좌변경 가져오기
	@RequestMapping(value ="/reserve/supervisor/support/formroom/updateBeajeongps.do")
	public @ResponseBody ReturnHashMap updateBeajeongps(List<Map<String, Object>> paramMapList) {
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

		resultMap = FormroomService.updateBeajeongps(paramMapList);

		return resultMap;
	}
	
	//배정취소
	@RequestMapping(value ="/reserve/supervisor/support/formroom/cancelBaejeongNn.do")
	public @ResponseBody ReturnHashMap cancelBaejeongNn(List<Map<String, Object>> paramMapList) {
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

		resultMap = FormroomService.cancelBaejeongNn(paramMapList);

		return resultMap;
	}
	
	//입실처리
	@RequestMapping(value ="/reserve/supervisor/support/formroom/insertBaejeongNn.do")
	public @ResponseBody ReturnHashMap insertBaejeongNn(List<Map<String, Object>> paramMapList) {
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

		resultMap = FormroomService.insertBaejeongNn(paramMapList);

		return resultMap;
	}
		
	
	
	
	
}
