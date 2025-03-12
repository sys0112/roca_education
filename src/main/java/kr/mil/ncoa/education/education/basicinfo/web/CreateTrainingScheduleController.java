package kr.mil.ncoa.education.education.basicinfo.web;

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
import kr.mil.ncoa.education.education.basicinfo.service.CreateTrainingScheduleService;

@Controller
public class CreateTrainingScheduleController {

	@Resource(name = "educationCreateTrainingScheduleService")
	private CreateTrainingScheduleService createTrainingScheduleService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 훈련 일정생성 화면
	@SuppressWarnings("unchecked")
	@RequestMapping(value = {"/education/education/basicinfo/createTrainingSchedule.do"})
	public String createTrainingSchedule(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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
		
		// 훈련구분 리스트 가져오기(EE020)
		paramMap.put("daeCd", "EE020");
		paramMap.put("sayongYn", "Y");
		ReturnHashMap hunryeonGbMap = commonService.selectCommonCodeList(paramMap);
		if (hunryeonGbMap != null && hunryeonGbMap.containsKey("resultList")) {
			model.addAttribute("hunryeonGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) hunryeonGbMap.get("resultList") ));
		}

		// 조구분 리스트 가져오기(EE040)
		paramMap.put("daeCd", "EE040");
		paramMap.put("sayongYn", "Y");
		ReturnHashMap joGbMap = commonService.selectCommonCodeList(paramMap);
		if (joGbMap != null && joGbMap.containsKey("resultList")) {
			model.addAttribute("joGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) joGbMap.get("resultList") ));
		}

		// 학년 리스트 가져오기(DC040)
		paramMap.put("daeCd", "DC040");
		paramMap.put("sayongYn", "Y");
		paramMap.put("item03", "1");
		ReturnHashMap haknyeonMap = commonService.selectCommonCodeList(paramMap);
		if (haknyeonMap != null && haknyeonMap.containsKey("resultList")) {
			model.addAttribute("haknyeonList", CommonUtil.convertListToJson( (List<Map<String, Object>>) haknyeonMap.get("resultList") ));
		}

		// 훈련과정 리스트 가져오기(EE010)
		paramMap.remove("item03");
		paramMap.put("daeCd", "EE010");
		paramMap.put("sayongYn", "Y");
		paramMap.put("item02", "Y");
		ReturnHashMap hunryeonGwajeongMap = commonService.selectCommonCodeList(paramMap);
		if (hunryeonGwajeongMap != null && hunryeonGwajeongMap.containsKey("resultList")) {
			model.addAttribute("hunryeonGwajeongList", CommonUtil.convertListToJson( (List<Map<String, Object>>) hunryeonGwajeongMap.get("resultList") ));
		}

		return "education/education/basicinfo/createTrainingSchedule";
	}
	
	// 훈련일정 리스트 가져오기
	@RequestMapping(value ="/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do")
	public @ResponseBody ReturnHashMap selectTrainingScheduleList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = createTrainingScheduleService.selectTrainingScheduleList(paramMap);
		
		return resultMap;
	}

	// 교관/훈육관 권한 리스트 가져오기
	@RequestMapping(value ="/education/education/basicinfo/createTrainingSchedule/selectInstructorAuthList.do")
	public @ResponseBody ReturnHashMap selectInstructorAuthList() {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = createTrainingScheduleService.selectInstructorAuthList();
		
		return resultMap;
	}

	// 훈련일정 삭제
	@RequestMapping(value ="/education/education/basicinfo/createTrainingSchedule/deleteTrainingSchedule.do")
	public @ResponseBody ReturnHashMap deleteTrainingSchedule(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = createTrainingScheduleService.deleteTrainingSchedule(paramMap);
		
		return resultMap;
	}

	// 훈련일정 저장
	@RequestMapping(value ="/education/education/basicinfo/createTrainingSchedule/saveTrainingSchedule.do")
	public @ResponseBody ReturnHashMap saveTrainingSchedule(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = createTrainingScheduleService.saveTrainingSchedule(paramMapList);

		return resultMap;
	}
	
	// 교관/훈육관 권한 부여
	@RequestMapping(value ="/education/education/basicinfo/createTrainingSchedule/grantInstructorAuth.do")
	public @ResponseBody ReturnHashMap grantInstructorAuth(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = createTrainingScheduleService.grantInstructorAuth(paramMap);
		
		return resultMap;
	}

	// 교관/훈육관 권한 초기화
	@RequestMapping(value ="/education/education/basicinfo/createTrainingSchedule/clearInstructorAuth.do")
	public @ResponseBody ReturnHashMap clearInstructorAuth(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = createTrainingScheduleService.clearInstructorAuth(paramMap);
		
		return resultMap;
	}

}
