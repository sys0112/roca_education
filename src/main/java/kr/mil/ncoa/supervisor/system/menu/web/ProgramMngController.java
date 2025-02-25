package kr.mil.ncoa.supervisor.system.menu.web;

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
import kr.mil.ncoa.supervisor.system.menu.service.ProgramMngService;

@Controller
public class ProgramMngController {

	@Resource(name = "supervisorProgramMngService")
	private ProgramMngService programMngService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 업무관리 화면
	@SuppressWarnings("unchecked")
	@RequestMapping(value = {"/supervisor/system/menu/programMng.do"})
	public String programMng(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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

		// 권한등급 리스트 가져오기(CS210)
		paramMap.put("daeCd", "CS360");
		paramMap.put("sayongYn", "Y");
		ReturnHashMap roleLevelMap = commonService.selectCommonCodeList(paramMap);
		if (roleLevelMap != null && roleLevelMap.containsKey("resultList")) {
			model.addAttribute("roleLevelList", CommonUtil.convertListToJson( (List<Map<String, Object>>) roleLevelMap.get("resultList") ));
		}

		return "supervisor/system/menu/programMng";
	}
	
	// 프로그램 리스트 가져오기
	@RequestMapping(value ="/supervisor/system/menu/programMng/selectProgramList.do")
	public @ResponseBody ReturnHashMap selectProgramList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = programMngService.selectProgramList(paramMap);
		
		return resultMap;
	}

	// 상세업무 리스트 가져오기
	@RequestMapping(value ="/supervisor/system/menu/programMng/selectEopmuGbList.do")
	public @ResponseBody ReturnHashMap selectEopmuGbList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = programMngService.selectEopmuGbList(paramMap);
		
		return resultMap;
	}

	// 역할 리스트 가져오기
	@RequestMapping(value ="/supervisor/system/menu/programMng/selectRoleList.do")
	public @ResponseBody ReturnHashMap selectRoleList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = programMngService.selectRoleList(paramMap);
		
		return resultMap;
	}

	// 프로그램ID 변경시 체크
	@RequestMapping(value ="/supervisor/system/menu/programMng/checkProgram.do")
	public @ResponseBody ReturnHashMap checkProgram(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = programMngService.checkProgram(paramMap);

		return resultMap;
	}

	// 프로그램 삭제
	@RequestMapping(value ="/supervisor/system/menu/programMng/deleteProgram.do")
	public @ResponseBody ReturnHashMap deleteProgram(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = programMngService.deleteProgram(paramMap);
		
		return resultMap;
	}

	// 프로그램 저장
	@RequestMapping(value ="/supervisor/system/menu/programMng/saveProgram.do")
	public @ResponseBody ReturnHashMap saveProgram(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = programMngService.saveProgram(paramMapList);

		return resultMap;
	}
}
