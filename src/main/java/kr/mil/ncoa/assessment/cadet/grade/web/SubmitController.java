package kr.mil.ncoa.assessment.cadet.grade.web;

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
import kr.mil.ncoa.assessment.cadet.grade.service.StatusSubmitTaskService;
import kr.mil.ncoa.assessment.cadet.grade.service.SubmitService;
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

@Controller
public class SubmitController {
	
	@Resource(name = "assessmentSubmitService")
	private SubmitService SubmitService;
	
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	
	@RequestMapping(value ="/assessment/cadet/grade/submit.do")
	public String submit(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {
		
		
		// 메뉴 접속로그 저장
		commonService.insertLogMenu(paramMap);

		// 메뉴정보
		model.addAttribute("menuInfo", CommonUtil.convertMapToJson( paramMap.getMap() ));
		
		return "/assessment/cadet/grade/submit";
	}
	
	@RequestMapping(value ="/assessment/cadet/grade/submit/selectVChk.do")
	public @ResponseBody ReturnHashMap selectVChk(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		
		resultMap = SubmitService.selectVChk(paramMap);
		
		return resultMap;
	}
	
	@RequestMapping(value ="/assessment/cadet/grade/submit/procD.do")
	public @ResponseBody ReturnHashMap procD(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		
		resultMap = SubmitService.procD(paramMap);
		
		return resultMap;
	}
	
	@RequestMapping(value ="/assessment/cadet/grade/submit/selectSubmitList.do")
	public @ResponseBody ReturnHashMap selectSubmitList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		System.out.println("selectSubmitList???" + paramMap);
		
		resultMap = SubmitService.selectSubmitList(paramMap);
		
		return resultMap;
	}
	
	@RequestMapping(value ="/assessment/cadet/grade/submit/selectSubmitList2.do")
	public @ResponseBody ReturnHashMap selectSubmitList2(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		System.out.println("selectSubmitList2???" + paramMap);
		
		resultMap = SubmitService.selectSubmitList2(paramMap);
		
		return resultMap;
	}
	
	@RequestMapping(value ="/assessment/cadet/grade/submit/selectSubmitList3.do")
	public @ResponseBody ReturnHashMap selectSubmitList3(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = SubmitService.selectSubmitList3(paramMap);
		
		return resultMap;
	}
	
	@RequestMapping(value ="/assessment/cadet/grade/submit/fnJipgye.do")
	public @ResponseBody ReturnHashMap fnJipgye(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		
		resultMap = SubmitService.fnJipgye(paramMap);
		
		return resultMap;
	}
	
	@RequestMapping(value ="/assessment/cadet/grade/submit/fnJaechul.do")
	public @ResponseBody ReturnHashMap fnJaechul(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		
		resultMap = SubmitService.fnJaechul(paramMap);
		
		return resultMap;
	}

}
