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
public class GradeInquiryController {
	
	@Resource(name = "assessmentGradeInquiryService")
	private GradeInquiryService GradeInquiryService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	@RequestMapping(value = "/assessment/trainee/grade/gradeInquiry.do")
	public String assessmentBasicMng(ParamMap paramMap, HttpServletRequest request, HttpSession session,
			ModelMap model) throws Exception {

		// 메뉴 접속로그 저장
		commonService.insertLogMenu(paramMap);

		// 메뉴정보
		model.addAttribute("menuInfo", CommonUtil.convertMapToJson(paramMap.getMap()));
		
		// 판정방법 리스트 가져오기(AA210)
				paramMap.put("daeCd", "AA150");
				paramMap.put("sayongYn", "Y");
				paramMap.put("item03", "Y");
				ReturnHashMap jeongjeongMethodMap = commonService.selectCommonCodeList(paramMap);
				if (jeongjeongMethodMap != null && jeongjeongMethodMap.containsKey("resultList")) {
					model.addAttribute("jeongjeongMethodList", CommonUtil.convertListToJson( (List<Map<String, Object>>) jeongjeongMethodMap.get("resultList") ));
				}
				
				System.out.println("jeongjeongMethodMap: " + jeongjeongMethodMap );
				
		return "assessment/trainee/grade/gradeInquiry";
	}

	@RequestMapping(value = "/assessment/trainee/grade/selectGradeInquiryList.do")
	public @ResponseBody ReturnHashMap selectGradeInquiryList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

//		 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg", "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}

		resultMap = GradeInquiryService.selectGradeInquiryList(paramMap);

		return resultMap;
	}
	
	@RequestMapping(value = "/assessment/trainee/grade/selectGradeInquiryList2.do")
	public @ResponseBody ReturnHashMap selectGradeInquiryList2(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

//		 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg", "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		System.out.println("📦 updateGradeInquiry### paramMap: " + paramMap);

		resultMap = GradeInquiryService.selectGradeInquiryList2(paramMap);

		return resultMap;
	}
	
	// 이의제기 제출
	@RequestMapping(value ="/assessment/trainee/grade/updateGradeInquiry.do")
	public @ResponseBody ReturnHashMap updateGradeInquiry(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
			Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
			if (!isAuthenticated) {
				resultMap.put("resultCode", "-9999");
				resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
				return resultMap;
			}
		
			System.out.println("📦 updateGradeInquiry111 paramMap: " + paramMap);
			

		    
		resultMap = GradeInquiryService.updateGradeInquiry(paramMap);
		
		return resultMap;
	}

}
