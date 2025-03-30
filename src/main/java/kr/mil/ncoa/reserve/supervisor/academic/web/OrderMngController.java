package kr.mil.ncoa.reserve.supervisor.academic.web;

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
import kr.mil.ncoa.reserve.supervisor.academic.service.OrderMngService;
import kr.mil.ncoa.supervisor.system.menu.service.BusinessMngService;

@Controller
public class OrderMngController {

	@Resource(name = "reserveOrderMngService")
	private OrderMngService orderMngService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 교육과정별 기수관리 화면
	@SuppressWarnings("unchecked")
	@RequestMapping(value = {"/reserve/supervisor/academic/orderMng.do"})
	public String orderMng(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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

		// 과정구분 리스트 가져오기(MA020)
		paramMap.put("daeCd", "MA020");
		paramMap.put("sayongYn", "Y");
		ReturnHashMap gwajeongGbMap = commonService.selectCommonCodeList(paramMap);
		if (gwajeongGbMap != null && gwajeongGbMap.containsKey("resultList")) {
			model.addAttribute("gwajeongGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) gwajeongGbMap.get("resultList") ));
		}
		
		// 세부과정 리스트 가져오기(MA030)
		paramMap.put("daeCd", "MA030");
		paramMap.put("sayongYn", "Y");
		ReturnHashMap sinbunGbMap = commonService.selectCommonCodeList(paramMap);
		if (sinbunGbMap != null && sinbunGbMap.containsKey("resultList")) {
			model.addAttribute("sinbunGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) sinbunGbMap.get("resultList") ));
		}
		
		return "/reserve/supervisor/academic/orderMng";
	}
	
	// 교육과정별 기수 가져오기
	@RequestMapping(value ="/reserve/supervisor/academic/orderMng/selectOrderList.do")
	public @ResponseBody ReturnHashMap selectOrderList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = orderMngService.selectOrderList(paramMap);
		
		return resultMap;
	}

	// 교육과정별 기수 삭제전 체크사항
	@RequestMapping(value ="/reserve/supervisor/academic/orderMng/checkBeforeDelete.do")
	public @ResponseBody ReturnHashMap checkBeforeDelete(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = orderMngService.checkBeforeDelete(paramMap);
		
		return resultMap;
	}

	// 교육과정별 기수 삭제
	@RequestMapping(value ="/reserve/supervisor/academic/orderMng/deleteOrder.do")
	public @ResponseBody ReturnHashMap deleteOrder(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = orderMngService.deleteOrder(paramMap);
		
		return resultMap;
	}

	// 교육과정별 기수 저장
	@RequestMapping(value ="/reserve/supervisor/academic/orderMng/saveOrder.do")
	public @ResponseBody ReturnHashMap saveBusiness(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = orderMngService.saveOrder(paramMapList);

		return resultMap;
	}
}
