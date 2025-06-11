package kr.mil.ncoa.cadet.education.training.web;

import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestPart;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;

import egovframework.com.cmm.util.EgovUserDetailsHelper;
import kr.mil.ncoa.cadet.education.training.service.EnrollCourseService;
import kr.mil.ncoa.cadet.education.training.service.RemainLeavingService;
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

@Controller
public class RemainLeavingController {

	@Resource(name = "cadetRemainLeavingService")
	private RemainLeavingService remainLeavingService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 유급/퇴교자 관리 화면
	@SuppressWarnings("unchecked")
	@RequestMapping(value = {"/cadet/education/training/remainLeaving.do"})
	public String remainLeving(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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
		
		// 유급/퇴교 구분 리스트 가져오기(EE130)
		paramMap.put("daeCd", "EE130");
		ReturnHashMap yugeupToegyoGbMap = commonService.selectCommonCodeList(paramMap);
		if (yugeupToegyoGbMap != null && yugeupToegyoGbMap.containsKey("resultList")) {
			model.addAttribute("yugeupToegyoGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) yugeupToegyoGbMap.get("resultList") ));
		}

		// 유급항목 리스트 가져오기(EE140)
		paramMap.put("daeCd", "EE140");
		ReturnHashMap yugeupTypeMap = commonService.selectCommonCodeList(paramMap);
		if (yugeupTypeMap != null && yugeupTypeMap.containsKey("resultList")) {
			model.addAttribute("yugeupTypeList", CommonUtil.convertListToJson( (List<Map<String, Object>>) yugeupTypeMap.get("resultList") ));
		}

		// 퇴교항목 리스트 가져오기(EE150)
		paramMap.put("daeCd", "EE150");
		ReturnHashMap toegyoTypeMap = commonService.selectCommonCodeList(paramMap);
		if (toegyoTypeMap != null && toegyoTypeMap.containsKey("resultList")) {
			model.addAttribute("toegyoTypeList", CommonUtil.convertListToJson( (List<Map<String, Object>>) toegyoTypeMap.get("resultList") ));
		}

		return "/cadet/education/training/remainLeaving";
	}

	// 훈련일정 리스트 가져오기
	@RequestMapping(value ="/cadet/education/training/remainLeaving/selectTrainingList.do")
	public @ResponseBody ReturnHashMap selectTrainingList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = remainLeavingService.selectTrainingList(paramMap);
		
		return resultMap;
	}

	// 훈련대상자 리스트 가져오기
	@RequestMapping(value ="/cadet/education/training/remainLeaving/selectPersonList.do")
	public @ResponseBody ReturnHashMap selectPersonList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = remainLeavingService.selectPersonList(paramMap);
		
		return resultMap;
	}

	// 대상자 저장
	@RequestMapping(value ="/cadet/education/training/remainLeaving/savePerson.do")
	public @ResponseBody ReturnHashMap saveManual(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = remainLeavingService.savePerson(paramMapList);

		return resultMap;
	}
	
}
