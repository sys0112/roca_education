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
import kr.mil.ncoa.education.education.basicinfo.service.CodeMngService;
import kr.mil.ncoa.education.support.equipment.service.ClassificationService;
import kr.mil.ncoa.education.support.equipment.service.RegistEquipmentService;

@Controller
public class RegistEquipmentController {

	@Resource(name = "educationRegistEquipmentService")
	private RegistEquipmentService registEquipmentService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 장비/교보재 등록 화면
	@SuppressWarnings("unchecked")
	@RequestMapping(value = {"/education/support/equipment/registEquipment.do"})
	public String registEquipment(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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
		
		// 장비구분 리스트 가져오기(ES020)
		paramMap.put("daeCd", "ES020");
		paramMap.put("sayongYn", "Y");
		ReturnHashMap jangbiGbMap = commonService.selectCommonCodeList(paramMap);
		if (jangbiGbMap != null && jangbiGbMap.containsKey("resultList")) {
			model.addAttribute("jangbiGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) jangbiGbMap.get("resultList") ));
		}

		return "/education/support/equipment/registEquipment";
	}
	
	// 교육장비/보조재 리스트 가져오기
	@RequestMapping(value ="/education/support/equipment/registEquipment/selectEquipmentList.do")
	public @ResponseBody ReturnHashMap selectEquipmentList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registEquipmentService.selectEquipmentList(paramMap);
		
		return resultMap;
	}

	// 교육장비/보조재 삭제
	@RequestMapping(value ="/education/support/equipment/registEquipment/deleteEquipment.do")
	public @ResponseBody ReturnHashMap deleteEquipment(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registEquipmentService.deleteEquipment(paramMap);
		
		return resultMap;
	}

	// 교육장비/보조재 저장
	@RequestMapping(value ="/education/support/equipment/registEquipment/saveEquipment.do")
	public @ResponseBody ReturnHashMap saveEquipment(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registEquipmentService.saveEquipment(paramMapList);

		return resultMap;
	}
}
