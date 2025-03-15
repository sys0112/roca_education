package kr.mil.ncoa.education.support.equipment.web;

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
import kr.mil.ncoa.education.support.equipment.service.CodeService;

@Controller
public class CodeController {

	@Resource(name = "educationCodeService")
	private CodeService codeService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 코드부여(관리자) 화면
	@SuppressWarnings("unchecked")
	@RequestMapping(value = {"/education/support/equipment/code.do"})
	public String code(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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
		
		// 통제구분 리스트 가져오기(ES030)
		paramMap.put("daeCd", "ES030");
		paramMap.put("sayongYn", "Y");
		ReturnHashMap tongjeGbMap = commonService.selectCommonCodeList(paramMap);
		if (tongjeGbMap != null && tongjeGbMap.containsKey("resultList")) {
			model.addAttribute("tongjeGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) tongjeGbMap.get("resultList") ));
		}

		return "/education/support/equipment/code";
	}
	
	// 교육장비/보조재 코드 리스트 가져오기
	@RequestMapping(value ="/education/support/equipment/code/selectCodeList.do")
	public @ResponseBody ReturnHashMap selectCodeList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = codeService.selectCodeList(paramMap);
		
		return resultMap;
	}

	// 교육장비/보조재 코드 삭제
	@RequestMapping(value ="/education/support/equipment/code/deleteCode.do")
	public @ResponseBody ReturnHashMap deleteCode(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = codeService.deleteCode(paramMap);
		
		return resultMap;
	}

	// 교육장비/보조재 코드 저장
	@RequestMapping(value ="/education/support/equipment/code/saveCode.do")
	public @ResponseBody ReturnHashMap saveCode(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = codeService.saveCode(paramMapList);

		return resultMap;
	}
}
