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
import kr.mil.ncoa.education.education.training.service.RntcCadetMngService;

@Controller
public class RntcCadetMngController {

	@Resource(name = "educationRntcCadetMngService")
	private RntcCadetMngService rntcCadetMngService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 후보생별 학군단관리 화면
	@RequestMapping(value = {"/education/education/training/rntcCadetMng.do"})
	public String registerCadet(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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
		
		return "/education/education/training/rntcCadetMng";
	}

	// 과정별 훈련대상자 리스트 가져오기
	@RequestMapping(value ="/education/education/training/rntcCadetMng/selectCadetList.do")
	public @ResponseBody ReturnHashMap selectCadetList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = rntcCadetMngService.selectCadetList(paramMap);
		
		return resultMap;
	}
	
	// 훈련대상자 저장
	@RequestMapping(value ="/education/education/training/rntcCadetMng/saveCadet.do")
	public @ResponseBody ReturnHashMap saveCadet(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = rntcCadetMngService.saveCadet(paramMapList);

		return resultMap;
	}

}
