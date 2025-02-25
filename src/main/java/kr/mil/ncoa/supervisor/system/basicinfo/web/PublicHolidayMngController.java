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
import kr.mil.ncoa.supervisor.system.basicinfo.service.PublicHolidayMngService;

@Controller
public class PublicHolidayMngController {

	@Resource(name = "supervisorPublicHolidayMngService")
	private PublicHolidayMngService publicHolidayMngService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 공휴일관리 화면
	@RequestMapping(value = {"/supervisor/system/basicinfo/publicHolidayMng.do"})
	public String publicHolidayMng(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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
		
		return "supervisor/system/basicinfo/publicHolidayMng";
	}
	
	// 공휴일리스트 가져오기
	@RequestMapping(value ="/supervisor/system/basicinfo/publicHolidayMng/selectPublicHolidayList.do")
	public @ResponseBody ReturnHashMap selectPublicHolidayList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = publicHolidayMngService.selectPublicHolidayList(paramMap);
		
		return resultMap;
	}

	// 공휴일 삭제
	@RequestMapping(value ="/supervisor/system/basicinfo/publicHolidayMng/deletePublicHoliday.do")
	public @ResponseBody ReturnHashMap deletePublicHoliday(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = publicHolidayMngService.deletePublicHoliday(paramMap);
		
		return resultMap;
	}

	// 공휴일 저장
	@RequestMapping(value ="/supervisor/system/basicinfo/publicHolidayMng/savePublicHoliday.do")
	public @ResponseBody ReturnHashMap savePublicHoliday(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = publicHolidayMngService.savePublicHoliday(paramMapList);

		return resultMap;
	}
}
