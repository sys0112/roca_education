package kr.mil.ncoa.education.support.facility.web;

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
import kr.mil.ncoa.education.support.facility.service.FacilityCodeMngService;

@Controller
public class FacilityCodeMngController {

	@Resource(name = "educationFacilityCodeMngService")
	private FacilityCodeMngService facilityCodeMngService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 코드관리 화면
	@RequestMapping(value = {"/education/support/facility/facilityCodeMng.do"})
	public String groundCodeMng(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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
		
		return "/education/support/facility/facilityCodeMng";
	}
	
	// 시설물 코드 리스트 가져오기
	@RequestMapping(value ="/education/support/facility/facilityCodeMng/selectFacilityCodeList.do")
	public @ResponseBody ReturnHashMap selectFacilityCodeList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = facilityCodeMngService.selectFacilityCodeList(paramMap);
		
		return resultMap;
	}

	// 시설물 코드 삭제
	@RequestMapping(value ="/education/support/facility/facilityCodeMng/deleteFacilityCode.do")
	public @ResponseBody ReturnHashMap deleteFacilityCode(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = facilityCodeMngService.deleteFacilityCode(paramMap);
		
		return resultMap;
	}

	// 시설물 코드 저장
	@RequestMapping(value ="/education/support/facility/facilityCodeMng/saveFacilityCode.do")
	public @ResponseBody ReturnHashMap saveGroundCode(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = facilityCodeMngService.saveFacilityCode(paramMapList);

		return resultMap;
	}
}
