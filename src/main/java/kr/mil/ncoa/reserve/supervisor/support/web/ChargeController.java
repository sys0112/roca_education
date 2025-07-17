package kr.mil.ncoa.reserve.supervisor.support.web;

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
import kr.mil.ncoa.reserve.supervisor.assessment.service.SumMngService;
import kr.mil.ncoa.reserve.supervisor.support.service.*;;

@Controller
public class ChargeController {
	
	@Resource(name = "reserveChargeService")
	private ChargeService ChargeService;
	
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	// 요금정산 화면 
	@SuppressWarnings("unchecked")
	@RequestMapping(value ="/reserve/supervisor/support/charge.do")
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
		//paramMap.put("daeCd", "MA110");
		//paramMap.put("sayongYn", "Y");
		//ReturnHashMap panjeongGbMap = commonService.selectCommonCodeList(paramMap);
		//if (panjeongGbMap != null && panjeongGbMap.containsKey("resultList")) {
		//	model.addAttribute("panjeongGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) panjeongGbMap.get("resultList") ));
		//}
		
        return "reserve/supervisor/support/charge";
    }
	
	// 은행,계좌 데이터 가져오기 
	@RequestMapping(value ="/reserve/supervisor/support/charge/getAccountInfo.do")
	public @ResponseBody ReturnHashMap getAccountInfo(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = ChargeService.getAccountInfo(paramMap);
		
		return resultMap;
	}
	
	// 숙박비 데이터 가져오기 
	@RequestMapping(value ="/reserve/supervisor/support/charge/getSukbakInfo.do")
	public @ResponseBody ReturnHashMap getSukbakInfo(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = ChargeService.getSukbakInfo(paramMap);
		
		return resultMap;
	}
	
	// 요금정산 리스트 가져오기 
	@RequestMapping(value ="/reserve/supervisor/support/charge/selectChargeList.do")
	public @ResponseBody ReturnHashMap selectChargeList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = ChargeService.selectChargeList(paramMap);
		
		return resultMap;
	}
	
		
	// 편성반 리스트 가져오기 
	@RequestMapping(value ="/reserve/supervisor/support/charge/selectPsBanList.do")
	public @ResponseBody ReturnHashMap selectPsBanList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = ChargeService.selectPsBanList(paramMap);
		
		return resultMap;
	}
	
	// 건물코드 리스트 가져오기 
	@RequestMapping(value ="/reserve/supervisor/support/charge/selectSGeonmulCdList.do")
	public @ResponseBody ReturnHashMap selectSGeonmulCdList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = ChargeService.selectSGeonmulCdList(paramMap);
		
		return resultMap;
	}
	
	// 층선택 리스트 가져오기 
	@RequestMapping(value ="/reserve/supervisor/support/charge/selectSchengCdList.do")
	public @ResponseBody ReturnHashMap selectSchengCdList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = ChargeService.selectSchengCdList(paramMap);
		
		return resultMap;
	}
	
	// 계산 확정 여부 리스트 가져오기 
	@RequestMapping(value ="/reserve/supervisor/support/charge/hwakjeonCheck1.do")
	public @ResponseBody ReturnHashMap hwakjeonCheck1(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = ChargeService.hwakjeonCheck1(paramMap);
		
		return resultMap;
	}
	
	//관리비 계좌변경 가져오기
	@RequestMapping(value ="/reserve/supervisor/support/charge/saveGwanri.do")
	public @ResponseBody ReturnHashMap saveGwanri(List<Map<String, Object>> paramMapList) {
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

		resultMap = ChargeService.saveGwanri(paramMapList);

		return resultMap;
	}
	
	//숙박비 계좌변경 가져오기
	@RequestMapping(value ="/reserve/supervisor/support/charge/saveSukbak.do")
	public @ResponseBody ReturnHashMap saveSukbak(List<Map<String, Object>> paramMapList) {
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

		resultMap = ChargeService.saveSukbak(paramMapList);

		return resultMap;
	}
	
	//리스트 저장
	@RequestMapping(value ="/reserve/supervisor/support/charge/saveYogm1.do")
	public @ResponseBody ReturnHashMap saveYogm1(List<Map<String, Object>> paramMapList) {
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

		resultMap = ChargeService.saveYogm1(paramMapList);

		return resultMap;
	}
	
	@RequestMapping(value ="/reserve/supervisor/support/charge/hwakJechul.do")
	public @ResponseBody ReturnHashMap hwakJechul(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		
		resultMap = ChargeService.hwakJechul(paramMap);
		
		return resultMap;
	}
	
	@RequestMapping(value ="/reserve/supervisor/support/charge/hwakjeongYogm1.do")
	public @ResponseBody ReturnHashMap hwakjeongYogm1(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		
		resultMap = ChargeService.hwakjeongYogm1(paramMap);
		
		return resultMap;
	}
		
	@RequestMapping(value ="/reserve/supervisor/support/charge/deleteYogm1.do")
	public @ResponseBody ReturnHashMap deleteYogm1(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		
		resultMap = ChargeService.deleteYogm1(paramMap);
		
		return resultMap;
	}

}
