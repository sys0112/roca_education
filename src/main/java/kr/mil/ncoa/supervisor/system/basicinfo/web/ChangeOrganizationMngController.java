package kr.mil.ncoa.supervisor.system.basicinfo.web;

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
import kr.mil.ncoa.supervisor.system.basicinfo.service.ChangeOrganizationMngService;

@Controller
public class ChangeOrganizationMngController {

	@Resource(name = "supervisorChangeOrganizationMngService")
	private ChangeOrganizationMngService changeOrganizationMngService;

	@Resource(name = "CommonService")
	private CommonService commonService;
	
	// 조직변경이력관리 화면
	@RequestMapping(value = {"/supervisor/system/basicinfo/changeOrganizationMng.do"})
	public String changeOrganizationMng(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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

		return "supervisor/system/basicinfo/changeOrganizationMng";
	}
	
	// 부서리스트 가져오기
	@RequestMapping(value ="/supervisor/system/basicinfo/changeOrganizationMng/selectBuseoList.do")
	public @ResponseBody ReturnHashMap selectBuseoList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = changeOrganizationMngService.selectBuseoList(paramMap);
		
		return resultMap;
	}
	
	// 부서하위리스트 가져오기
	@RequestMapping(value ="/supervisor/system/basicinfo/changeOrganizationMng/selectBuseoDetailList.do")
	public @ResponseBody ReturnHashMap selectBuseoDetailList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = changeOrganizationMngService.selectBuseoDetailList(paramMap);
		
		return resultMap;
	}
	
	// 부서 변경이력 가져오기
	@RequestMapping(value ="/supervisor/system/basicinfo/changeOrganizationMng/selectChangeBuseoList.do")
	public @ResponseBody ReturnHashMap selectChangeBuseoList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = changeOrganizationMngService.selectChangeBuseoList(paramMap);
		
		return resultMap;
	}
}
