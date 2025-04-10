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
import kr.mil.ncoa.education.education.training.service.CreateTrainingBattalionService;

@Controller
public class CreateTrainingBattalionController {

	@Resource(name = "educationCreateTrainingBattalionService")
	private CreateTrainingBattalionService createTrainingBattalionService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 교육대대 생성 화면
	@SuppressWarnings("unchecked")
	@RequestMapping(value = {"/education/education/training/createTrainingBattalion.do"})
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
		
		// 편성구분 리스트 가져오기(EE060)
		paramMap.put("daeCd", "EE060");
		ReturnHashMap daedaeGbMap = commonService.selectCommonCodeList(paramMap);
		if (daedaeGbMap != null && daedaeGbMap.containsKey("resultList")) {
			model.addAttribute("daedaeGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) daedaeGbMap.get("resultList") ));
		}

		return "/education/education/training/createTrainingBattalion";
	}

	// 교육대대 리스트 가져오기
	@RequestMapping(value ="/education/education/training/createTrainingBattalion/selectBattalionList.do")
	public @ResponseBody ReturnHashMap selectBattalionList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = createTrainingBattalionService.selectBattalionList(paramMap);
		
		return resultMap;
	}

	// 교육대대 편성현황 트리 리스트 가져오기
	@RequestMapping(value ="/education/education/training/createTrainingBattalion/selectBattalionTreeList.do")
	public @ResponseBody ReturnHashMap selectBattalionTreeList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = createTrainingBattalionService.selectBattalionTreeList(paramMap);
		
		return resultMap;
	}

	// 교육대대 삭제
	@RequestMapping(value ="/education/education/training/createTrainingBattalion/deleteBattalion.do")
	public @ResponseBody ReturnHashMap deleteBattalion(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = createTrainingBattalionService.deleteBattalion(paramMap);
		
		return resultMap;
	}

	// 교육대대 저장
	@RequestMapping(value ="/education/education/training/createTrainingBattalion/saveBattalion.do")
	public @ResponseBody ReturnHashMap saveBattalion(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = createTrainingBattalionService.saveBattalion(paramMapList);

		return resultMap;
	}

	// 교육대대 편성여부 체크
	@RequestMapping(value ="/education/education/training/createTrainingBattalion/checkExist.do")
	public @ResponseBody ReturnHashMap checkExist(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = createTrainingBattalionService.checkExist(paramMap);
		
		return resultMap;
	}

	// 일괄생성
	@RequestMapping(value ="/education/education/training/createTrainingBattalion/saveBatch.do")
	public @ResponseBody ReturnHashMap saveBatch(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = createTrainingBattalionService.saveBatch(paramMap);
		
		return resultMap;
	}
}
