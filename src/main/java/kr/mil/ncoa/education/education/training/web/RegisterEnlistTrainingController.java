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
import kr.mil.ncoa.education.education.training.service.RegisterEnlistTrainingService;

@Controller
public class RegisterEnlistTrainingController {

	@Resource(name = "educationRegisterEnlistTrainingService")
	private RegisterEnlistTrainingService registerEnlistTrainingService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 입영훈련 대상자 등록 화면
	@RequestMapping(value = {"/education/education/training/registerEnlistTraining.do"})
	public String enrollCourse(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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
		
		// 현재 학군단 훈련정보
		model.addAttribute("TrainingSchedule", CommonUtil.convertMapToJson( commonService.selectTrainingScheduleRntc(paramMap) ).get("result"));
		
		return "/education/education/training/registerEnlistTraining";
	}

	// 후보생별 훈련일정 리스트 가져오기
	@RequestMapping(value ="/education/education/training/registerEnlistTraining/selectTrainingList.do")
	public @ResponseBody ReturnHashMap selectTrainingList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerEnlistTrainingService.selectTrainingList(paramMap);
		
		return resultMap;
	}
	
	// 훈련일정별 인원 집계 리스트 가져오기
	@RequestMapping(value ="/education/education/training/registerEnlistTraining/selectTotalList.do")
	public @ResponseBody ReturnHashMap selectTotalList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerEnlistTrainingService.selectTotalList(paramMap);
		
		return resultMap;
	}
	
	// 훈련대상자 입력기간 여부 가져오기
	@RequestMapping(value ="/education/education/training/registerEnlistTraining/selectAllowInput.do")
	public @ResponseBody ReturnHashMap selectAllowInput(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerEnlistTrainingService.selectAllowInput(paramMap);
		
		return resultMap;
	}
	
	// 대상자 삭제
	@RequestMapping(value ="/education/education/training/registerEnlistTraining/deletePerson.do")
	public @ResponseBody ReturnHashMap deletePerson(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerEnlistTrainingService.deletePerson(paramMapList);
		
		return resultMap;
	}

	// 대상자 저장
	@RequestMapping(value ="/education/education/training/registerEnlistTraining/savePerson.do")
	public @ResponseBody ReturnHashMap saveManual(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerEnlistTrainingService.savePerson(paramMapList);

		return resultMap;
	}

}
