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

@Controller
public class ClassificationController {

	@Resource(name = "educationClassificationService")
	private ClassificationService classificationService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 장비분류(관리자) 화면
	@SuppressWarnings("unchecked")
	@RequestMapping(value = {"/education/support/equipment/classification.do"})
	public String classification(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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

		return "/education/support/equipment/classification";
	}
	
	// 교육장비/보조재 분류 리스트 가져오기
	@RequestMapping(value ="/education/support/equipment/classification/selectClassificationList.do")
	public @ResponseBody ReturnHashMap selectClassificationList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = classificationService.selectClassificationList(paramMap);
		
		return resultMap;
	}

	// 교육장비/보조재 분류 삭제
	@RequestMapping(value ="/education/support/equipment/classification/deleteClassification.do")
	public @ResponseBody ReturnHashMap deleteClassification(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = classificationService.deleteClassification(paramMap);
		
		return resultMap;
	}

	// 교육장비/보조재 분류 저장
	@RequestMapping(value ="/education/support/equipment/classification/saveClassification.do")
	public @ResponseBody ReturnHashMap saveClassification(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = classificationService.saveClassification(paramMapList);

		return resultMap;
	}
}
