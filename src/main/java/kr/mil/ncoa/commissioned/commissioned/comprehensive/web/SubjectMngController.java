package kr.mil.ncoa.commissioned.commissioned.comprehensive.web;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestPart;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;

import egovframework.com.cmm.util.EgovUserDetailsHelper;
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

import kr.mil.ncoa.commissioned.commissioned.comprehensive.service.SubjectMngService;

@Controller
public class SubjectMngController {
	
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	@Resource(name = "commissionedSubjectMngService")
	private SubjectMngService subjectMngService;
	
	//평가과목 관리 화면
	@RequestMapping(value = {"/commissioned/commissioned/comprehensive/subjectMng.do"})
	public String registerChecklist(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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
		
		return "/commissioned/commissioned/comprehensive/subjectMng";
	}
	
	// 임평차수 리스트 가져오기
	@RequestMapping(value ="/commissioned/commissioned/comprehensive/subjectMng/selectIpChasuList.do")
	public @ResponseBody ReturnHashMap selectIpChasuList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = subjectMngService.selectIpChasuList(paramMap);
		return resultMap;
	}
	
	// 평가과목 리스트 가져오기 
	@RequestMapping(value ="/commissioned/commissioned/comprehensive/subjectMng/selectIpGwamokList.do")
	public @ResponseBody ReturnHashMap selectIpGwamokList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = subjectMngService.selectIpGwamokList(paramMap);
		
		return resultMap;
	}
	
	// 평가과목 저장
	@RequestMapping(value ="/commissioned/commissioned/comprehensive/subjectMng/saveSubjectMng.do")
	public @ResponseBody ReturnHashMap saveSubjectMng(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}

		resultMap = subjectMngService.saveSubjectMng(paramMapList);

		return resultMap;
	}
	
	// 평가과목 삭제 전 체크
	@RequestMapping(value ="/commissioned/commissioned/comprehensive/subjectMng/checkSubjectMng.do")
	public @ResponseBody ReturnHashMap checkSubjectMng(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = subjectMngService.checkSubjectMng(paramMap);
		
		return resultMap;
	}
	
	// 평가과목 삭제
	@RequestMapping(value ="/commissioned/commissioned/comprehensive/subjectMng/deleteSubjectMng.do")
	public @ResponseBody ReturnHashMap deleteSubjectMng(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = subjectMngService.deleteSubjectMng(paramMap);
		
		return resultMap;
	}
}
