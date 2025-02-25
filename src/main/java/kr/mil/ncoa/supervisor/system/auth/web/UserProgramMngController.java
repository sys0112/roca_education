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
import kr.mil.ncoa.supervisor.system.auth.service.UserProgramMngService;

@Controller
public class UserProgramMngController {

	@Resource(name = "supervisorUserProgramMngService")
	private UserProgramMngService userProgramMngService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 권한별 사용자관리 화면
	@RequestMapping(value = {"/supervisor/system/auth/userProgramMng.do"})
	public String userProgramMng(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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

		return "supervisor/system/auth/userProgramMng";
	}
	
	// 사용자 프로그램 리스트 가져오기
	@RequestMapping(value ="/supervisor/system/auth/userProgramMng/selectUserProgramList.do")
	public @ResponseBody ReturnHashMap selectAuthProgramList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = userProgramMngService.selectUserProgramList(paramMap);
		
		return resultMap;
	}
	
	// 프로그램 리스트 가져오기
	@RequestMapping(value ="/supervisor/system/auth/userProgramMng/selectProgramList.do")
	public @ResponseBody ReturnHashMap selectProgramList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = userProgramMngService.selectProgramList(paramMap);
		
		return resultMap;
	}

	// 사용자 프로그램 정보 저장
	@RequestMapping(value ="/supervisor/system/auth/userProgramMng/saveUserProgram.do")
	public @ResponseBody ReturnHashMap saveAuthUser(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = userProgramMngService.saveUserProgram(paramMapList);

		return resultMap;
	}
}
