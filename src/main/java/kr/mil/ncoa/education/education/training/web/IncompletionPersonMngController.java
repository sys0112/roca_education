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
import kr.mil.ncoa.education.education.training.service.IncompletionPersonMngService;

@Controller
public class IncompletionPersonMngController {

	@Resource(name = "educationIncompletionPersonMngService")
	private IncompletionPersonMngService incompletionPersonMngService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 과목미이수자 관리 화면
	@RequestMapping(value = {"/education/education/training/incompletionPersonMng.do"})
	public String incompletionPersonMng(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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
		
		return "/education/education/training/incompletionPersonMng";
	}

	// 과목미이수 후보생 리스트 가져오기
	@RequestMapping(value ="/education/education/training/incompletionPersonMng/selectCadetList.do")
	public @ResponseBody ReturnHashMap selectCadetList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = incompletionPersonMngService.selectCadetList(paramMap);
		
		return resultMap;
	}
	
	// 차수별 진행과목 리스트 가져오기
	@RequestMapping(value ="/education/education/training/incompletionPersonMng/selectSubjectList.do")
	public @ResponseBody ReturnHashMap selectSubjectList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = incompletionPersonMngService.selectSubjectList(paramMap);
		
		return resultMap;
	}
	
	// 미이수과목 저장
	@RequestMapping(value ="/education/education/training/incompletionPersonMng/saveSubject.do")
	public @ResponseBody ReturnHashMap saveSubject(ParamMap paramMap, List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = incompletionPersonMngService.saveSubject(paramMap, paramMapList);

		return resultMap;
	}

	// 엑셀 저장용 데이터 가져오기
	@RequestMapping(value ="/education/education/training/incompletionPersonMng/selectDataForExcel.do")
	public @ResponseBody ReturnHashMap selectDataForExcel(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = incompletionPersonMngService.selectDataForExcel(paramMap);
		
		return resultMap;
	}
	
}
