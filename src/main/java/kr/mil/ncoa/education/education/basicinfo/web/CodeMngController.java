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

@Controller
public class CodeMngController {

	@Resource(name = "educationCodeMngService")
	private CodeMngService codeMngService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 교육훈련 코드관리 화면
	@SuppressWarnings("unchecked")
	@RequestMapping(value = {"/education/education/basicinfo/codeMng.do"})
	public String codeMng(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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
		
		// 과목유형 리스트 가져오기(AA005)
		paramMap.put("daeCd", "AA005");
		paramMap.put("sayongYn", "Y");
		ReturnHashMap gwamokYuhyeongMap = commonService.selectCommonCodeList(paramMap);
		if (gwamokYuhyeongMap != null && gwamokYuhyeongMap.containsKey("resultList")) {
			model.addAttribute("gwamokYuhyeongList", CommonUtil.convertListToJson( (List<Map<String, Object>>) gwamokYuhyeongMap.get("resultList") ));
		}

		// 과목구분 리스트 가져오기(AA010)
		paramMap.put("daeCd", "AA010");
		paramMap.put("sayongYn", "Y");
		ReturnHashMap gwamokGbMap = commonService.selectCommonCodeList(paramMap);
		if (gwamokGbMap != null && gwamokGbMap.containsKey("resultList")) {
			model.addAttribute("gwamokGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) gwamokGbMap.get("resultList") ));
		}

		return "education/education/basicinfo/codeMng";
	}
	
	// 과목코드 리스트 가져오기
	@RequestMapping(value ="/education/education/basicinfo/codeMng/selectCodeList.do")
	public @ResponseBody ReturnHashMap selectCodeList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = codeMngService.selectCodeList(paramMap);
		
		return resultMap;
	}

	// 과목코드 삭제
	@RequestMapping(value ="/education/education/basicinfo/codeMng/deleteCode.do")
	public @ResponseBody ReturnHashMap deleteCode(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = codeMngService.deleteCode(paramMap);
		
		return resultMap;
	}

	// 과목코드 저장
	@RequestMapping(value ="/education/education/basicinfo/codeMng/saveCode.do")
	public @ResponseBody ReturnHashMap saveCode(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = codeMngService.saveCode(paramMapList);

		return resultMap;
	}
}
