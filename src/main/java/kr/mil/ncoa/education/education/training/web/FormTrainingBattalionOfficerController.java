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
import kr.mil.ncoa.education.education.training.service.FormTrainingBattalionOfficerService;

@Controller
public class FormTrainingBattalionOfficerController {

	@Resource(name = "educationFormTrainingBattalionOfficerService")
	private FormTrainingBattalionOfficerService formTrainingBattalionOfficerService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 교육대대 편성(훈육관)
	@RequestMapping(value = {"/education/education/training/formTrainingBattalionOfficer.do"})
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
		model.addAttribute("TrainingSchedule", CommonUtil.convertMapToJson( commonService.selectTrainingScheduleRntc(paramMap) ).get("result"));
		
		return "/education/education/training/formTrainingBattalionOfficer";
	}

	// 대대/중대 편성현황 가져오기
	@RequestMapping(value ="/education/education/training/formTrainingBattalionOfficer/selectSituationList.do")
	public @ResponseBody ReturnHashMap selectSituationList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = formTrainingBattalionOfficerService.selectSituationList(paramMap);
		
		return resultMap;
	}

	// 사관후보생 편성현황 가져오기
	@RequestMapping(value ="/education/education/training/formTrainingBattalionOfficer/selectCadetList.do")
	public @ResponseBody ReturnHashMap selectCadetList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = formTrainingBattalionOfficerService.selectCadetList(paramMap);
		
		return resultMap;
	}

	// 사관후보생 편성현황 저장
	@RequestMapping(value ="/education/education/training/formTrainingBattalionOfficer/saveCadet.do")
	public @ResponseBody ReturnHashMap saveBattalion(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = formTrainingBattalionOfficerService.saveCadet(paramMapList);

		return resultMap;
	}

	// 교육대대 편성여부 가져오기
	@RequestMapping(value ="/education/education/training/formTrainingBattalionOfficer/checkExist.do")
	public @ResponseBody ReturnHashMap checkExist(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = formTrainingBattalionOfficerService.checkExist(paramMap);
		
		return resultMap;
	}

	// 후보생 교번 부여여부 가져오기
	@RequestMapping(value ="/education/education/training/formTrainingBattalionOfficer/checkGrant.do")
	public @ResponseBody ReturnHashMap checkGrant(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = formTrainingBattalionOfficerService.checkGrant(paramMap);
		
		return resultMap;
	}

	// 교번 일괄생성
	@RequestMapping(value ="/education/education/training/formTrainingBattalionOfficer/batchGyobeon.do")
	public @ResponseBody ReturnHashMap saveBatch(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = formTrainingBattalionOfficerService.batchGyobeon(paramMap);
		
		return resultMap;
	}

	// 대대 일괄변경
	@RequestMapping(value ="/education/education/training/formTrainingBattalionOfficer/batchDaedae.do")
	public @ResponseBody ReturnHashMap batchDaedae(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = formTrainingBattalionOfficerService.batchDaedae(paramMapList);
		
		return resultMap;
	}
	
	// 엑셀 저장용 데이터 가져오기
	@RequestMapping(value ="/education/education/training/formTrainingBattalionOfficer/selectDataForExcel.do")
	public @ResponseBody ReturnHashMap selectDataForExcel(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = formTrainingBattalionOfficerService.selectDataForExcel(paramMap);
		
		return resultMap;
	}
}
