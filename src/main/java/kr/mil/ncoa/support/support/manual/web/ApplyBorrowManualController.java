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
import kr.mil.ncoa.education.support.manual.service.ApplyBorrowManualService;

@Controller
public class ApplyBorrowManualController {

	@Resource(name = "educationApplyBorrowManualService")
	private ApplyBorrowManualService applyBorrowManualService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 교범신청 화면
	@SuppressWarnings("unchecked")
	@RequestMapping(value = {"/education/support/manual/applyBorrowManual.do"})
	public String applyBorrowManual(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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
		
		// 교범구분 리스트 가져오기(ES010)
		paramMap.put("daeCd", "ES010");
		paramMap.put("sayongYn", "Y");
		ReturnHashMap gyobeomGbMap = commonService.selectCommonCodeList(paramMap);
		if (gyobeomGbMap != null && gyobeomGbMap.containsKey("resultList")) {
			model.addAttribute("gyobeomGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) gyobeomGbMap.get("resultList") ));
		}

		return "/education/support/manual/applyBorrowManual";
	}
	
	// 교범 대여현황 리스트 가져오기
	@RequestMapping(value ="/education/support/manual/applyBorrowManual/selectBorrowList.do")
	public @ResponseBody ReturnHashMap selectManualClassList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = applyBorrowManualService.selectBorrowList(paramMap);
		
		return resultMap;
	}

	// 교범대여신청서 삭제
	@RequestMapping(value ="/education/support/manual/applyBorrowManual/deleteBorrow.do")
	public @ResponseBody ReturnHashMap deleteManualClass(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = applyBorrowManualService.deleteBorrow(paramMap);
		
		return resultMap;
	}

	// 대여 정보 가져오기(popup)
	@RequestMapping(value ="/education/support/manual/applyBorrowManual/selectBorrowInfo.do")
	public @ResponseBody ReturnHashMap selectBorrowInfo(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = applyBorrowManualService.selectBorrowInfo(paramMap);
		
		return resultMap;
	}

	// 교범 정보 가져오기(popup)
	@RequestMapping(value ="/education/support/manual/applyBorrowManual/selectManualInfo.do")
	public @ResponseBody ReturnHashMap selectManualInfo(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = applyBorrowManualService.selectManualInfo(paramMap);
		
		return resultMap;
	}

	// 연체 정보 리스트 가져오기(popup)
	@RequestMapping(value ="/education/support/manual/applyBorrowManual/selectLateInfoList.do")
	public @ResponseBody ReturnHashMap selectLateInfoList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = applyBorrowManualService.selectLateInfoList(paramMap);
		
		return resultMap;
	}

	// 입력폼 체크전 서버 체크로직
	@RequestMapping(value ="/education/support/manual/applyBorrowManual/checkLimit.do")
	public @ResponseBody ReturnHashMap checkProgram(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = applyBorrowManualService.checkLimit(paramMap);

		return resultMap;
	}

	// 교범 대여 신청서 저장
	@RequestMapping(value ="/education/support/manual/applyBorrowManual/saveBorrow.do")
	public @ResponseBody ReturnHashMap saveBorrow(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = applyBorrowManualService.saveBorrow(paramMapList);

		return resultMap;
	}
}
