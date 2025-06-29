package kr.mil.ncoa.commissioned.commissioned.shortterm.web;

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

import kr.mil.ncoa.commissioned.commissioned.shortterm.service.ShorttermAttendanceService;

@Controller
public class ShorttermAttendanceController {
	
	@Resource(name = "CommonService")
	private CommonService commonService;
		
	@Resource(name = "commissionedShorttermAttendanceService")
	private ShorttermAttendanceService shorttermAttendanceService;
	
	// 학사/단기 적부심의 임관심의 대상자 
	@RequestMapping(value ="/commissioned/commissioned/shortterm/shorttermAttendance.do")
	public String shorttermAttendance(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {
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
		
        return "commissioned/commissioned/shortterm/shorttermAttendance";
    }
	
	// 리스트 조회
	@RequestMapping(value ="/commissioned/commissioned/school/shorttermAttendance/selectList.do")
	public @ResponseBody ReturnHashMap selectList(ParamMap paramMap) {
		System.out.println("전달되는 paramMap: " + paramMap);
		ReturnHashMap resultMap = new ReturnHashMap();
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = shorttermAttendanceService.selectList(paramMap);
		
		return resultMap;
	}

	// 저장
	@RequestMapping(value ="/commissioned/commissioned/school/shorttermAttendance/saveResultMng.do")
	public @ResponseBody ReturnHashMap saveResultMng(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		// resultMap = shorttermAttendanceService.saveResultMng(paramMapList);
		return resultMap;
	}

	// 중복 검증
	@RequestMapping(value ="/commissioned/commissioned/school/shorttermAttendance/checkDuplicate.do")
	public @ResponseBody ReturnHashMap checkDuplicate(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		// resultMap = shorttermAttendanceService.checkDuplicate(paramMapList);
		return resultMap;
	}

	// 일괄적용
	@RequestMapping(value ="/commissioned/commissioned/school/shorttermAttendance/batchApply.do")
	public @ResponseBody ReturnHashMap batchApply(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		// resultMap = shorttermAttendanceService.batchApply(paramMapList);
		return resultMap;
	}

	// 통지서 번호 부여
	@RequestMapping(value ="/commissioned/commissioned/school/shorttermAttendance/assignNoticeNumber.do")
	public @ResponseBody ReturnHashMap assignNoticeNumber(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}	
		// resultMap = shorttermAttendanceService.assignNoticeNumber(paramMapList);
		return resultMap;
	}
}
