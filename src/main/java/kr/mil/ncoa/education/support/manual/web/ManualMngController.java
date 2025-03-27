package kr.mil.ncoa.education.support.manual.web;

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
import kr.mil.ncoa.education.support.manual.service.ManualMngService;

@Controller
public class ManualMngController {

	@Resource(name = "educationManualMngService")
	private ManualMngService manualMngService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 교범관리 화면
	@RequestMapping(value = {"/education/support/manual/manualMng.do"})
	public String registManualClass(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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
		
		return "/education/support/manual/manualMng";
	}
	
	// 교범 리스트 가져오기
	@RequestMapping(value ="/education/support/manual/manualMng/selectManualClassList.do")
	public @ResponseBody ReturnHashMap selectManualList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = manualMngService.selectManualList(paramMap);
		
		return resultMap;
	}

	// 교범 분할 리스트 가져오기
	@RequestMapping(value ="/education/support/manual/manualMng/selectDivideManualList.do")
	public @ResponseBody ReturnHashMap selectDivideManualList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = manualMngService.selectDivideManualList(paramMap);
		
		return resultMap;
	}

	// 교범 분할처리
	@RequestMapping(value ="/education/support/manual/manualMng/divideManual.do")
	public @ResponseBody ReturnHashMap divideManual(ParamMap paramMap, List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = manualMngService.divideManual(paramMap, paramMapList);

		return resultMap;
	}
	
	// 교범 삭제
	@RequestMapping(value ="/education/support/manual/manualMng/deleteManual.do")
	public @ResponseBody ReturnHashMap deleteManualClass(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = manualMngService.deleteManual(paramMapList);
		
		return resultMap;
	}

	// 교범 폐기처리
	@RequestMapping(value ="/education/support/manual/manualMng/discardManual.do")
	public @ResponseBody ReturnHashMap discardManual(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = manualMngService.discardManual(paramMapList);

		return resultMap;
	}
	
	// 교범 저장
	@RequestMapping(value ="/education/support/manual/manualMng/saveManual.do")
	public @ResponseBody ReturnHashMap saveManual(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = manualMngService.saveManual(paramMapList);

		return resultMap;
	}
}
