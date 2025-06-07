package kr.mil.ncoa.support.support.ground.web;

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
import kr.mil.ncoa.support.support.ground.service.StatusGroundService;

@Controller
public class StatusGroundController {

	@Resource(name = "supportStatusGroundService")
	private StatusGroundService statusGroundService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 훈련장사용신청 화면
	@RequestMapping(value = {"/support/support/ground/statusGround.do"})
	public String applyGround(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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
		
		return "/support/support/ground/statusGround";
	}
	
	// 훈련장사용신청 리스트 가져오기
	@RequestMapping(value ="/support/support/ground/statusGround/selectApplyGroundList.do")
	public @ResponseBody ReturnHashMap selectApplyGroundList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = statusGroundService.selectApplyGroundList(paramMap);
		
		return resultMap;
	}

	// 훈련장코드 리스트 가져오기
	@RequestMapping(value ="/support/support/ground/statusGround/selectGroundCodeList.do")
	public @ResponseBody ReturnHashMap selectGroundCodeList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = statusGroundService.selectGroundCodeList(paramMap);
		
		return resultMap;
	}

	// 신청정보 가져오기(popup)
	@RequestMapping(value ="/support/support/ground/statusGround/selectApplyGround.do")
	public @ResponseBody ReturnHashMap selectApplyGround(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = statusGroundService.selectApplyGround(paramMap);
		
		return resultMap;
	}

	// 신청서 삭제
	@RequestMapping(value ="/support/support/ground/statusGround/deleteApplyGround.do")
	public @ResponseBody ReturnHashMap deleteApplyGround(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = statusGroundService.deleteApplyGround(paramMap);
		
		return resultMap;
	}

	// 신청서 저장
	@RequestMapping(value ="/support/support/ground/statusGround/saveApplyGround.do")
	public @ResponseBody ReturnHashMap saveApplyGround(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = statusGroundService.saveApplyGround(paramMapList);

		return resultMap;
	}

	// 훈련장 사용불가기간 체크
	@RequestMapping(value ="/support/support/ground/statusGround/checkGround.do")
	public @ResponseBody ReturnHashMap checkGround(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		resultMap = statusGroundService.checkGround(paramMap);
		
		return resultMap;
	}
}
