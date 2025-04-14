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

import kr.mil.ncoa.assessment.assessment.grade.service.ObjectionMngInstructorService;
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;
import egovframework.com.cmm.util.EgovUserDetailsHelper;

@Controller
public class ObjectionMngInstructorController {
	
	@Resource(name = "assessmentObjectionMngInstructorService")
	private ObjectionMngInstructorService objectionMngInstructorService;
	
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	
	@RequestMapping(value ="/assessment/assessment/grade/objectionMngInstructor.do")
	public String registerTaskInstructor(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {
		
		
		// 메뉴 접속로그 저장
		commonService.insertLogMenu(paramMap);

		// 메뉴정보
		model.addAttribute("menuInfo", CommonUtil.convertMapToJson( paramMap.getMap() ));
		
		return "/assessment/assessment/grade/objectionMngInstructor";
	}
	
	
	@RequestMapping(value ="/assessment/assessment/grade/selectObjectionMngInstructorList.do")
	public @ResponseBody ReturnHashMap selectObjectionMngInstructorList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = objectionMngInstructorService.selectObjectionMngInstructorList(paramMap);
		
		return resultMap;
	}
	
	@RequestMapping(value ="/assessment/assessment/grade/selectObjectionMngInstructorDetailInfo.do")
	public @ResponseBody ReturnHashMap selectDetailInfo(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = objectionMngInstructorService.selectObjectionMngInstructorDetailInfo(paramMap);
		
		return resultMap;
	}
	
	@RequestMapping(value ="/assessment/assessment/grade/selectObjectionMngInstructorDetailInfoSE.do")
	public @ResponseBody ReturnHashMap selectObjectionMngInstructorDetailInfoSE(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = objectionMngInstructorService.selectObjectionMngInstructorDetailInfoSE(paramMap);
		
		return resultMap;
	}
	
	@RequestMapping(value ="/assessment/assessment/grade/selectHwakjeongCountByGwamok.do")
	public @ResponseBody ReturnHashMap selectHwakjeongCountByGwamok(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = objectionMngInstructorService.selectHwakjeongCountByGwamok(paramMap);
		
		return resultMap;
	}	
	
	@RequestMapping(value ="/assessment/assessment/grade/saveObjectionMngInstructor01.do")
	public @ResponseBody ReturnHashMap saveObjectionMngInstructor01(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = objectionMngInstructorService.saveObjectionMngInstructor01(paramMap);
		
		return resultMap;
	}	
	
	

}
