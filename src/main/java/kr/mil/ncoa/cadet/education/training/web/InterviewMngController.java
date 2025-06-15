package kr.mil.ncoa.cadet.education.training.web;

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
import kr.mil.ncoa.cadet.education.training.service.InterviewMngService;
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

@Controller
public class InterviewMngController {

	@Resource(name = "cadetInterviewMngService")
	private InterviewMngService interviewMngService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 유급/퇴교자 관리 화면
	@SuppressWarnings("unchecked")
	@RequestMapping(value = {"/cadet/education/training/interviewMng.do"})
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
		
		// 후보생지도구분 중 면담(11) 가져오기(DC120)
		paramMap.put("daeCd", "DC120");
		paramMap.put("soCd", "11");
		ReturnHashMap myeondamGbMap = commonService.selectCommonCodeList(paramMap);
		if (myeondamGbMap != null && myeondamGbMap.containsKey("resultList")) {
			model.addAttribute("myeondamGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) myeondamGbMap.get("resultList") ));
		}

		return "/cadet/education/training/interviewMng";
	}

	// 훈련일정 리스트 가져오기
	@RequestMapping(value ="/cadet/education/training/interviewMng/selectTrainingList.do")
	public @ResponseBody ReturnHashMap selectTrainingList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = interviewMngService.selectTrainingList(paramMap);
		
		return resultMap;
	}

	// 훈련대상자 리스트 가져오기
	@RequestMapping(value ="/cadet/education/training/interviewMng/selectPersonList.do")
	public @ResponseBody ReturnHashMap selectPersonList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = interviewMngService.selectPersonList(paramMap);
		
		return resultMap;
	}

	// 면담 리스트 가져오기
	@RequestMapping(value ="/cadet/education/training/interviewMng/selectInterviewList.do")
	public @ResponseBody ReturnHashMap selectInterviewList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = interviewMngService.selectInterviewList(paramMap);
		
		return resultMap;
	}

	// 면담내용 저장
	@RequestMapping(value ="/cadet/education/training/interviewMng/saveInterview.do")
	public @ResponseBody ReturnHashMap saveInterview(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = interviewMngService.saveInterview(paramMapList);

		return resultMap;
	}
	
	// 면담내용 삭제
	@RequestMapping(value ="/cadet/education/training/interviewMng/deleteInterview.do")
	public @ResponseBody ReturnHashMap deleteInterview(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = interviewMngService.deleteInterview(paramMap);
		
		return resultMap;
	}

}
