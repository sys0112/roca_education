package kr.mil.ncoa.assessment.assessment.standard.web;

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
import kr.mil.ncoa.assessment.assessment.standard.service.RegisterChecklistService;
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

@Controller
public class RegisterChecklistController {

	@Resource(name = "assessmentRegisterChecklistService")
	private RegisterChecklistService registerChecklistService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 코드관리 화면
	@SuppressWarnings("unchecked")
	@RequestMapping(value = {"/assessment/assessment/standard/registerChecklist.do"})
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
		
		// 과제특성 리스트 가져오기(AA040)
		paramMap.put("daeCd", "AA040");
		paramMap.put("sayongYn", "Y");
		ReturnHashMap gwajeTeukseongMap = commonService.selectCommonCodeList(paramMap);
		if (gwajeTeukseongMap != null && gwajeTeukseongMap.containsKey("resultList")) {
			model.addAttribute("gwajeTeukseongList", CommonUtil.convertListToJson( (List<Map<String, Object>>) gwajeTeukseongMap.get("resultList") ));
		}

		// 평가방법 리스트 가져오기(AA020)
		paramMap.put("daeCd", "AA020");
		paramMap.put("sayongYn", "Y");
		ReturnHashMap pyeonggaMethodMap = commonService.selectCommonCodeList(paramMap);
		if (pyeonggaMethodMap != null && pyeonggaMethodMap.containsKey("resultList")) {
			model.addAttribute("pyeonggaMethodList", CommonUtil.convertListToJson( (List<Map<String, Object>>) pyeonggaMethodMap.get("resultList") ));
		}

		// 가감점방식 리스트 가져오기(AA180)
		paramMap.put("daeCd", "AA180");
		paramMap.put("sayongYn", "Y");
		ReturnHashMap gamjeomTypeMap = commonService.selectCommonCodeList(paramMap);
		if (gamjeomTypeMap != null && gamjeomTypeMap.containsKey("resultList")) {
			model.addAttribute("gamjeomTypeList", CommonUtil.convertListToJson( (List<Map<String, Object>>) gamjeomTypeMap.get("resultList") ));
		}

		return "/assessment/assessment/standard/registerChecklist";
	}
	
	// 과정별 평가과목 리스트 가져오기
	@RequestMapping(value ="/assessment/assessment/standard/registerChecklist/selectSubjectList.do")
	public @ResponseBody ReturnHashMap selectSubjectList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerChecklistService.selectSubjectList(paramMap);
		
		return resultMap;
	}

	// 세부과제 리스트 가져오기
	@RequestMapping(value ="/assessment/assessment/standard/registerChecklist/selectSubjectDetailList.do")
	public @ResponseBody ReturnHashMap selectSubjectDetailList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerChecklistService.selectSubjectDetailList(paramMap);
		
		return resultMap;
	}

	// 평가등급 및 기준범위 리스트 가져오기
	@RequestMapping(value ="/assessment/assessment/standard/registerChecklist/selectRankList.do")
	public @ResponseBody ReturnHashMap selectRankList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerChecklistService.selectRankList(paramMap);
		
		return resultMap;
	}

	// 상세내역 저장
	@RequestMapping(value ="/assessment/assessment/standard/registerChecklist/saveSubjectDetail.do")
	public @ResponseBody ReturnHashMap saveSubjectDetail(ParamMap paramMap, List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerChecklistService.saveSubjectDetail(paramMap, paramMapList);

		return resultMap;
	}
	
	// 세부과제 삭제
	@RequestMapping(value ="/assessment/assessment/standard/registerChecklist/deleteSubjectDetail.do")
	public @ResponseBody ReturnHashMap deleteGroundCode(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerChecklistService.deleteSubjectDetail(paramMap);
		
		return resultMap;
	}

	// 등급 삭제
	@RequestMapping(value ="/assessment/assessment/standard/registerChecklist/deleteRank.do")
	public @ResponseBody ReturnHashMap deleteRank(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerChecklistService.deleteRank(paramMap);
		
		return resultMap;
	}
}
