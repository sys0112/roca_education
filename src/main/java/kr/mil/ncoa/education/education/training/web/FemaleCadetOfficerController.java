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
import kr.mil.ncoa.education.education.training.service.FemaleCadetOfficerService;

@Controller
public class FemaleCadetOfficerController {

	@Resource(name = "educationFemaleCadetOfficerService")
	private FemaleCadetOfficerService femaleCadetOfficerService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 여후보생대대 훈육관 화면
	@RequestMapping(value = {"/education/education/training/femaleCadetOfficer.do"})
	public String femaleCadetOfficer(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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
		
		return "/education/education/training/femaleCadetOfficer";
	}

	// 여후보생대대 훈육관 리스트 가져오기
	@RequestMapping(value ="/education/education/training/femaleCadetOfficer/selectFemaleList.do")
	public @ResponseBody ReturnHashMap selectFemaleList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = femaleCadetOfficerService.selectFemaleList(paramMap);
		
		return resultMap;
	}
	
	// 훈육관 삭제
	@RequestMapping(value ="/education/education/training/femaleCadetOfficer/deletePerson.do")
	public @ResponseBody ReturnHashMap deletePerson(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = femaleCadetOfficerService.deletePerson(paramMap);
		
		return resultMap;
	}

	// 훈육관 저장
	@RequestMapping(value ="/education/education/training/femaleCadetOfficer/savePerson.do")
	public @ResponseBody ReturnHashMap savePerson(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = femaleCadetOfficerService.savePerson(paramMapList);

		return resultMap;
	}

}
