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
import kr.mil.ncoa.education.support.manual.service.ApproveBorrowManualService;

@Controller
public class ApproveBorrowManualController {

	@Resource(name = "educationApproveBorrowManualService")
	private ApproveBorrowManualService approveBorrowManualService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 대출승인(관리자) 화면
	@SuppressWarnings("unchecked")
	@RequestMapping(value = {"/education/support/manual/approveBorrowManual.do"})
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

		return "/education/support/manual/approveBorrowManual";
	}
	
	// 교범 대여신청현황 리스트 가져오기
	@RequestMapping(value ="/education/support/manual/approveBorrowManual/selectApplyBorrowList.do")
	public @ResponseBody ReturnHashMap selectApplyBorrowList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = approveBorrowManualService.selectApplyBorrowList(paramMap);
		
		return resultMap;
	}

	// 교범대여신청서 삭제
	@RequestMapping(value ="/education/support/manual/approveBorrowManual/deleteBorrow.do")
	public @ResponseBody ReturnHashMap deleteManualClass(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = approveBorrowManualService.deleteBorrow(paramMap);
		
		return resultMap;
	}

	// 승인/반려 일괄처리
	@RequestMapping(value ="/education/support/manual/approveBorrowManual/saveBatch.do")
	public @ResponseBody ReturnHashMap saveBatch(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = approveBorrowManualService.saveBatch(paramMapList);

		return resultMap;
	}
}
