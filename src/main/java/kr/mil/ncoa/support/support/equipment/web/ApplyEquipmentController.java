package kr.mil.ncoa.education.support.equipment.web;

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
import kr.mil.ncoa.education.support.equipment.service.ApplyEquipmentService;

@Controller
public class ApplyEquipmentController {

	@Resource(name = "educationApplyEquipmentService")
	private ApplyEquipmentService applyEquipmentService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 교육장비/교보재 신청 화면
	@RequestMapping(value = {"/education/support/equipment/applyEquipment.do"})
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
		
		return "/education/support/equipment/applyEquipment";
	}
	
	// 교육장비/교보재 신청 리스트 가져오기
	@RequestMapping(value ="/education/support/equipment/applyEquipment/selectApplyEquipmentList.do")
	public @ResponseBody ReturnHashMap selectApplyEquipmentList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = applyEquipmentService.selectApplyEquipmentList(paramMap);
		
		return resultMap;
	}

	// 교육장비/교보재 신청 상세 리스트 가져오기
	@RequestMapping(value ="/education/support/equipment/applyEquipment/selectApplyEquipmentDetailList.do")
	public @ResponseBody ReturnHashMap selectApplyEquipmentDetailList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = applyEquipmentService.selectApplyEquipmentDetailList(paramMap);
		
		return resultMap;
	}

	// 교육장비/교보재 수령 및 반납 리스트 가져오기
	@RequestMapping(value ="/education/support/equipment/applyEquipment/selectApplyEquipmentInOutList.do")
	public @ResponseBody ReturnHashMap selectApplyEquipmentInOutList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = applyEquipmentService.selectApplyEquipmentInOutList(paramMap);
		
		return resultMap;
	}

	// 신청서 정보 가져오기(popup)
	@RequestMapping(value ="/education/support/equipment/applyEquipment/selectApplyEquipmentInfo.do")
	public @ResponseBody ReturnHashMap selectApplyEquipmentInfo(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = applyEquipmentService.selectApplyEquipmentInfo(paramMap);
		
		return resultMap;
	}

	// 교육장비/교보재 신청 상세정보 가져오기(popup)
	@RequestMapping(value ="/education/support/equipment/applyEquipment/selectApplyEquipmentDetailInfo.do")
	public @ResponseBody ReturnHashMap selectApplyEquipmentDetailInfo(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = applyEquipmentService.selectApplyEquipmentDetailInfo(paramMap);
		
		return resultMap;
	}

	// 교육장비/교보재 수령 정보 가져오기(popup)
	@RequestMapping(value ="/education/support/equipment/applyEquipment/selectReceiveInfo.do")
	public @ResponseBody ReturnHashMap selectReceiveInfo(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = applyEquipmentService.selectReceiveInfo(paramMap);
		
		return resultMap;
	}

	// 교육장비/교보재 반납 정보 가져오기(popup)
	@RequestMapping(value ="/education/support/equipment/applyEquipment/selectReturnInfo.do")
	public @ResponseBody ReturnHashMap selectReturnInfo(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = applyEquipmentService.selectReturnInfo(paramMap);
		
		return resultMap;
	}

	// 교육장비/교보재 신청서 삭제
	@RequestMapping(value ="/education/support/equipment/applyEquipment/deleteApplyEquipment.do")
	public @ResponseBody ReturnHashMap deleteApplyEquipment(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = applyEquipmentService.deleteApplyEquipment(paramMap);
		
		return resultMap;
	}

	// 교육장비/교보재 신청서 상세항목 삭제
	@RequestMapping(value ="/education/support/equipment/applyEquipment/deleteApplyEquipmentDetail.do")
	public @ResponseBody ReturnHashMap deleteApplyEquipmentDetail(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = applyEquipmentService.deleteApplyEquipmentDetail(paramMap);
		
		return resultMap;
	}

	// 교육장비/교보재 신청서 저장
	@RequestMapping(value ="/education/support/equipment/applyEquipment/saveApplyEquipment.do")
	public @ResponseBody ReturnHashMap saveApplyEquipment(ParamMap paramMap, List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = applyEquipmentService.saveApplyEquipment(paramMap, paramMapList);

		return resultMap;
	}
}
