package kr.mil.ncoa.education.support.equipment.web;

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
import kr.mil.ncoa.education.support.equipment.service.SubmitEquipmentMngService;

@Controller
public class SubmitEquipmentMngController {

	@Resource(name = "educationSubmitEquipmentMngService")
	private SubmitEquipmentMngService submitEquipmentMngService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 승인(관리자) 화면
	@RequestMapping(value = {"/education/support/equipment/submitEquipmentMng.do"})
	public String applyEquipment(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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
		
		return "/education/support/equipment/submitEquipmentMng";
	}

	// 일괄처리
	@RequestMapping(value ="/education/support/equipment/submitEquipmentMng/saveBatch.do")
	public @ResponseBody ReturnHashMap saveBatch(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = submitEquipmentMngService.saveBatch(paramMap);

		return resultMap;
	}
}
