package kr.mil.ncoa.assessment.assessment.grade.web;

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
import kr.mil.ncoa.assessment.assessment.grade.service.StatusSubmitTaskService;

@Controller
public class StatusSubmitTaskController {
	
	@Resource(name = "assessmentStatusSubmitTaskService")
	private StatusSubmitTaskService statusSubmitTaskService;
	
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	
	@RequestMapping(value ="/assessment/assessment/grade/statusSubmitTask.do")
	public String registerTaskInstructor(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {
		
		
		// 메뉴 접속로그 저장
		commonService.insertLogMenu(paramMap);

		// 메뉴정보
		model.addAttribute("menuInfo", CommonUtil.convertMapToJson( paramMap.getMap() ));
		
		return "/assessment/assessment/grade/statusSubmitTask";
	}
	
	
	@RequestMapping(value ="/assessment/assessment/grade/selectStatusSubmitTaskList.do")
	public @ResponseBody ReturnHashMap selectStatusSubmitTaskList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		System.out.println("📦  paramMap: selectStatusCheckTaskList2" + paramMap);
		System.out.println("📌 BB adminYn: " + paramMap.get("adminYn"));
		System.out.println("📌 BB userId: " + paramMap.get("userId"));
		
		resultMap = statusSubmitTaskService.selectStatusSubmitTaskList(paramMap);
		
		return resultMap;
	}
	
	@RequestMapping(value ="/assessment/assessment/grade/selectStatusSubmitTaskList2.do")
	public @ResponseBody ReturnHashMap selectStatusSubmitTaskList2(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = statusSubmitTaskService.selectStatusSubmitTaskList2(paramMap);
		
		return resultMap;
	}

}
