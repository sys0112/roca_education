package kr.mil.ncoa.commissioned.commissioned.school.web;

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

import kr.mil.ncoa.commissioned.commissioned.school.service.SchoolInqueryResultService;

@Controller
public class SchoolInqueryResultController{
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	@Resource(name = "commissionedSchoolInqueryResultService")
	private SchoolInqueryResultService schoolInqueryResultService;
	
	// 학군사관 적부심의 
	@RequestMapping(value ="/commissioned/commissioned/school/schoolInqueryResult.do")
	public String schoolInqueryResult(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {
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
		
        return "commissioned/commissioned/school/schoolInqueryResult";
    }
	
	// 리스트 조회
	@RequestMapping(value ="/commissioned/commissioned/school/schoolInqueryResult/selectList.do")
	public @ResponseBody ReturnHashMap selectList(ParamMap paramMap) {
		System.out.println("전달되는 paramMap: " + paramMap);
		ReturnHashMap resultMap = new ReturnHashMap();
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = schoolInqueryResultService.selectList(paramMap);
		
		return resultMap;
	}

	// 저장
	@RequestMapping(value ="/commissioned/commissioned/school/schoolInqueryResult/saveResultMng.do")
	public @ResponseBody ReturnHashMap saveResultMng(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		// resultMap = schoolInqueryResultService.saveResultMng(paramMapList);
		return resultMap;
	}
	
	// 적부 조회
	@RequestMapping(value ="/commissioned/commissioned/school/schoolInqueryResult/selectIpIljeongList.do")
	public @ResponseBody ReturnHashMap selectIpIljeongList(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		// resultMap = schoolInqueryResultService.selectIpIljeongList(paramMapList);
		return resultMap;
	}

	// 상태 가져오기
	@RequestMapping(value ="/commissioned/commissioned/school/schoolInqueryResult/selectState.do")
	public @ResponseBody ReturnHashMap selectState(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		// resultMap = schoolInqueryResultService.selectState(paramMapList);
		return resultMap;
	}
}
