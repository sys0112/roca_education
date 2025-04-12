package kr.mil.ncoa.education.education.training.web;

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
import kr.mil.ncoa.education.education.training.service.FormGroupMngService;

@Controller
public class FormGroupMngController {

	@Resource(name = "educationFormGroupMngService")
	private FormGroupMngService formGroupMngService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 교육대대 편성(훈육관)
	@RequestMapping(value = {"/education/education/training/formGroupMngService.do"})
	public String createTrainingBattalion(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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
		
		// 현재 훈련정보
		model.addAttribute("TrainingSchedule", CommonUtil.convertMapToJson( commonService.selectTrainingSchedule(paramMap) ).get("result"));
		
		return "/education/education/training/formGroupMngService";
	}

	// 교육대대 편성현황 가져오기
	@RequestMapping(value ="/education/education/training/formGroupMngService/selectSituationList.do")
	public @ResponseBody ReturnHashMap selectSituationList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = formGroupMngService.selectSituationList(paramMap);
		
		return resultMap;
	}

	// 교육단 편성 리스트 가져오기
	@RequestMapping(value ="/education/education/training/formGroupMngService/selectGroupList.do")
	public @ResponseBody ReturnHashMap selectGroupList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = formGroupMngService.selectGroupList(paramMap);
		
		return resultMap;
	}
	
	// 대상자 삭제
	@RequestMapping(value ="/education/education/training/formGroupMngService/deletePerson.do")
	public @ResponseBody ReturnHashMap deletePerson(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = formGroupMngService.deletePerson(paramMap);
		
		return resultMap;
	}
	
	// 대상자 저장
	@RequestMapping(value ="/education/education/training/formGroupMngService/savePerson.do")
	public @ResponseBody ReturnHashMap saveSubjectDetail(ParamMap paramMap, List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = formGroupMngService.savePerson(paramMap, paramMapList);

		return resultMap;
	}

	// 권한부여(팝업)
	@RequestMapping(value ="/education/education/training/formGroupMngService/grant.do")
	public @ResponseBody ReturnHashMap grant(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = formGroupMngService.grant(paramMap);
		
		return resultMap;
	}

	// 권한해제(팝업)
	@RequestMapping(value ="/education/education/training/formGroupMngService/revoke.do")
	public @ResponseBody ReturnHashMap revoke(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = formGroupMngService.revoke(paramMap);
		
		return resultMap;
	}

}
