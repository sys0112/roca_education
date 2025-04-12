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
import kr.mil.ncoa.education.education.training.service.FormTrainingBattalionService;

@Controller
public class FormTrainingBattalionController {

	@Resource(name = "educationFormTrainingBattalionService")
	private FormTrainingBattalionService formTrainingBattalionService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 교육대대 편성 화면
	@RequestMapping(value = {"/education/education/training/formTrainingBattalion.do"})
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
		
		return "/education/education/training/formTrainingBattalion";
	}

	// 대대/중대 편성현황 가져오기
	@RequestMapping(value ="/education/education/training/formTrainingBattalion/selectSituationList.do")
	public @ResponseBody ReturnHashMap selectSituationList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = formTrainingBattalionService.selectSituationList(paramMap);
		
		return resultMap;
	}

	// 사관후보생 편성현황 가져오기
	@RequestMapping(value ="/education/education/training/formTrainingBattalion/selectCadetList.do")
	public @ResponseBody ReturnHashMap selectCadetList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = formTrainingBattalionService.selectCadetList(paramMap);
		
		return resultMap;
	}

	// 사관후보생 편성현황 저장
	@RequestMapping(value ="/education/education/training/formTrainingBattalion/saveCadet.do")
	public @ResponseBody ReturnHashMap saveBattalion(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = formTrainingBattalionService.saveCadet(paramMapList);

		return resultMap;
	}

	// 교육대대 편성여부 가져오기
	@RequestMapping(value ="/education/education/training/formTrainingBattalion/checkExist.do")
	public @ResponseBody ReturnHashMap checkExist(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = formTrainingBattalionService.checkExist(paramMap);
		
		return resultMap;
	}

	// 후보생 교번 부여여부 가져오기
	@RequestMapping(value ="/education/education/training/formTrainingBattalion/checkGrant.do")
	public @ResponseBody ReturnHashMap checkGrant(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = formTrainingBattalionService.checkGrant(paramMap);
		
		return resultMap;
	}

	// 교번 일괄생성
	@RequestMapping(value ="/education/education/training/formTrainingBattalion/batchGyobeon.do")
	public @ResponseBody ReturnHashMap saveBatch(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = formTrainingBattalionService.batchGyobeon(paramMap);
		
		return resultMap;
	}

	// 대대 일괄변경(관리자용)
	@RequestMapping(value ="/education/education/training/formTrainingBattalion/batchDaedae.do")
	public @ResponseBody ReturnHashMap batchDaedae(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = formTrainingBattalionService.batchDaedae(paramMapList);
		
		return resultMap;
	}
	
	// 교육대대 훈련대상인원 가져오기(전국단위 팝업)
	@RequestMapping(value ="/education/education/training/formTrainingBattalion/selectPersonList.do")
	public @ResponseBody ReturnHashMap selectPersonList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = formTrainingBattalionService.selectPersonList(paramMap);
		
		return resultMap;
	}
	
	// 전국단위 교육대대 편성(전국단위 팝업)
	@RequestMapping(value ="/education/education/training/formTrainingBattalion/batchDaedaeAll.do")
	public @ResponseBody ReturnHashMap batchDaedaeAll(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = formTrainingBattalionService.batchDaedaeAll(paramMap);
		
		return resultMap;
	}
	
	// 편성현황 리스트 가져오기(권역/학군단 단위 팝업)
	@RequestMapping(value ="/education/education/training/formTrainingBattalion/selectStatusList.do")
	public @ResponseBody ReturnHashMap selectStatusList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = formTrainingBattalionService.selectStatusList(paramMap);
		
		return resultMap;
	}
	
	// 권역/학군단 단위 교육대대 편성(권역/학군단 단위 팝업)
	@RequestMapping(value ="/assessment/assessment/standard/formTrainingBattalion/batchDaedaeRntc.do")
	public @ResponseBody ReturnHashMap batchDaedaeRntc(ParamMap paramMap, List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = formTrainingBattalionService.batchDaedaeRntc(paramMap, paramMapList);

		return resultMap;
	}
	
}
