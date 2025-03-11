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
import kr.mil.ncoa.education.education.basicinfo.service.InstructorMngService;

@Controller
public class InstructorMngController {

	@Resource(name = "educationInstructorMngService")
	private InstructorMngService instructorMngService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 교육훈련 코드관리 화면
	@SuppressWarnings("unchecked")
	@RequestMapping(value = {"/education/education/basicinfo/instructorMng.do"})
	public String instructorMng(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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
		
		return "education/education/basicinfo/instructorMng";
	}
	
	// 과목코드 리스트 가져오기
	@RequestMapping(value ="/education/education/basicinfo/instructorMng/selectInstructorList.do")
	public @ResponseBody ReturnHashMap selectCodeList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = instructorMngService.selectInstructorList(paramMap);
		
		return resultMap;
	}

	// 과목코드 삭제
	@RequestMapping(value ="/education/education/basicinfo/instructorMng/deleteInstructor.do")
	public @ResponseBody ReturnHashMap deleteCode(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = instructorMngService.deleteInstructor(paramMap);
		
		return resultMap;
	}

	// 과목코드 저장
	@RequestMapping(value ="/education/education/basicinfo/instructorMng/saveInstructor.do")
	public @ResponseBody ReturnHashMap saveInstructor(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = instructorMngService.saveInstructor(paramMapList);

		return resultMap;
	}
}
