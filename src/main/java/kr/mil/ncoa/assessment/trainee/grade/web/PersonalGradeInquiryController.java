package kr.mil.ncoa.assessment.trainee.grade.web;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.com.cmm.util.EgovUserDetailsHelper;
import kr.mil.ncoa.assessment.trainee.grade.service.*;
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

@Controller
public class PersonalGradeInquiryController {
	
	@Resource(name = "assessmentPersonalGradeInquiryService")
	private PersonalGradeInquiryService PersonalGradeInquiryService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	@RequestMapping(value = "/assessment/trainee/grade/personalGradeInquiry.do")
	public String assessmentPersonalGradeInquiry(ParamMap paramMap, HttpServletRequest request, HttpSession session,
			ModelMap model) throws Exception {

		// 메뉴 접속로그 저장
		commonService.insertLogMenu(paramMap);

		// 메뉴정보
		model.addAttribute("menuInfo", CommonUtil.convertMapToJson(paramMap.getMap()));
		
				
		return "assessment/trainee/grade/personalGradeInquiry";
	}
	
	@RequestMapping(value = "/assessment/trainee/grade/selectPersonalGradeInquiryList.do")
	public @ResponseBody ReturnHashMap selectPersonalGradeInquiryList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

//		 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg", "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}

		resultMap = PersonalGradeInquiryService.selectPersonalGradeInquiryList(paramMap);

		return resultMap;
	}

	@RequestMapping(value = "/assessment/trainee/grade/manage/sincheong.do")
	public @ResponseBody ReturnHashMap sincheong(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

//		 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg", "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		//System.out.println("이의제기 신청.,: " + paramMap);

		resultMap = PersonalGradeInquiryService.manageSincheong(paramMap);

		return resultMap;
	}


}
