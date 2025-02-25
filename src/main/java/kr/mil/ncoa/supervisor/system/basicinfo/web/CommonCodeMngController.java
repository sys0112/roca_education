package kr.mil.ncoa.supervisor.system.basicinfo.web;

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
import kr.mil.ncoa.supervisor.system.basicinfo.service.CommonCodeMngService;

@Controller
public class CommonCodeMngController {

	@Resource(name = "supervisorCommonCodeMngService")
	private CommonCodeMngService commonCodeMngService;
	
	@Resource(name = "CommonService")
	private CommonService commonService;

	// 공통코드관리 화면
	@RequestMapping(value = {"/supervisor/system/basicinfo/commonCodeMng.do"})
	public String commonCodeMng(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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

		return "supervisor/system/basicinfo/commonCodeMng";
	}
	
	// 대분류 리스트 가져오기
	@RequestMapping(value ="/supervisor/system/basicinfo/commonCodeMng/selectCodeList.do")
	public @ResponseBody ReturnHashMap selectCodeList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = commonCodeMngService.selectCodeList(paramMap);
		
		return resultMap;
	}
	
	// 소분류 리스트 가져오기
	@RequestMapping(value ="/supervisor/system/basicinfo/commonCodeMng/selectDetailCodeList.do")
	public @ResponseBody ReturnHashMap selectDetailCodeList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = commonCodeMngService.selectDetailCodeList(paramMap);
		
		return resultMap;
	}

	// 대분류코드 삭제
	@RequestMapping(value ="/supervisor/system/basicinfo/commonCodeMng/deleteCode.do")
	public @ResponseBody ReturnHashMap deleteCode(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = commonCodeMngService.deleteCode(paramMap);
		
		return resultMap;
	}

	// 대분류코드 저장
	@RequestMapping(value ="/supervisor/system/basicinfo/commonCodeMng/saveCode.do")
	public @ResponseBody ReturnHashMap saveCode(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = commonCodeMngService.saveCode(paramMapList);

		return resultMap;
	}

	// 소분류코드 삭제
	@RequestMapping(value ="/supervisor/system/basicinfo/commonCodeMng/deleteDetailCode.do")
	public @ResponseBody ReturnHashMap deleteDetailCode(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = commonCodeMngService.deleteDetailCode(paramMap);
		
		return resultMap;
	}

	// 소분류코드 저장
	@RequestMapping(value ="/supervisor/system/basicinfo/commonCodeMng/saveDetailCode.do")
	public @ResponseBody ReturnHashMap saveDetailCode(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = commonCodeMngService.saveDetailCode(paramMapList);

		return resultMap;
	}
}
