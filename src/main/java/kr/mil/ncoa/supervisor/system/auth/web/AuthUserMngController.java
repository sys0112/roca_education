package kr.mil.ncoa.supervisor.system.auth.web;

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
import kr.mil.ncoa.supervisor.system.auth.service.AuthUserMngService;

@Controller
public class AuthUserMngController {

	@Resource(name = "supervisorAuthUserMngService")
	private AuthUserMngService authUserMngService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 권한별 사용자관리 화면
	@SuppressWarnings("unchecked")
	@RequestMapping(value = {"/supervisor/system/auth/authUserMng.do"})
	public String authUserMng(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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

		// 사용자구분 리스트 가져오기(CS130)
		paramMap.put("daeCd", "CS130");
		ReturnHashMap userGbMap = commonService.selectCommonCodeList(paramMap);
		if (userGbMap != null && userGbMap.containsKey("resultList")) {
			model.addAttribute("userGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) userGbMap.get("resultList") ));
		}
		// 권한등급 리스트 가져오기(CS360)
		paramMap.put("daeCd", "CS360");
		paramMap.put("sayongYn", "Y");
		ReturnHashMap roleLevelMap = commonService.selectCommonCodeList(paramMap);
		if (roleLevelMap != null && roleLevelMap.containsKey("resultList")) {
			model.addAttribute("roleLevelList", CommonUtil.convertListToJson( (List<Map<String, Object>>) roleLevelMap.get("resultList") ));
		}

		return "supervisor/system/auth/authUserMng";
	}
	
	// 권한 리스트 가져오기
	@RequestMapping(value ="/supervisor/system/auth/authUserMng/selectAuthList.do")
	public @ResponseBody ReturnHashMap selectAuthList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = authUserMngService.selectAuthList(paramMap);
		
		return resultMap;
	}

	// 권한별 사용자 리스트 가져오기
	@RequestMapping(value ="/supervisor/system/auth/authUserMng/selectAuthUserList.do")
	public @ResponseBody ReturnHashMap selectAuthUserList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = authUserMngService.selectAuthUserList(paramMap);
		
		return resultMap;
	}

	// 권한별 프로그램 리스트 가져오기
	@RequestMapping(value ="/supervisor/system/auth/authUserMng/selectAuthProgramList.do")
	public @ResponseBody ReturnHashMap selectAuthProgramList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = authUserMngService.selectAuthProgramList(paramMap);
		
		return resultMap;
	}
	
	// 권한별 사용자 저장
	@RequestMapping(value ="/supervisor/system/auth/authUserMng/saveAuthUser.do")
	public @ResponseBody ReturnHashMap saveAuthUser(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = authUserMngService.saveAuthUser(paramMapList);

		return resultMap;
	}
}
