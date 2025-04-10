package kr.mil.ncoa.assessment.assessment.grade.web;

import java.util.ArrayList;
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
import egovframework.rte.psl.dataaccess.util.EgovMap;
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;
import kr.mil.ncoa.assessment.assessment.grade.service.UpdateSeongjuckDateChangeService;

@Controller
public class UpdateSeongjuckDateChangeController {
	
	@Resource(name = "assessmentUpdateSeongjuckDateChangeService")
	private UpdateSeongjuckDateChangeService updateSeongjuckDateChangeService;
	
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	@RequestMapping(value ="/assessment/assessment/grade/updateSeongjuckDateChange.do")
	public @ResponseBody ReturnHashMap updateSeongjuckDateChange(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
//		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
//		if (!isAuthenticated) {
//			resultMap.put("resultCode", "-9999");
//			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
//			return resultMap;
//		}
		
		resultMap = updateSeongjuckDateChangeService.saveSeongjuckDateChange(paramMap);
		
		return resultMap;
	}
	
	// 대대별 담당교관 목록 저장 
	@RequestMapping(value ="/assessment/assessment/grade/updateSeongjuckDateChange2.do")
	public @ResponseBody ReturnHashMap updateSeongjuckDateChange(@RequestParam Map<String, Object> paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg", "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		
		// 전체 paramMap 로그
		System.out.println("==== [updateSeongjuckDateChange] paramMap 전체 ====");
		System.out.println("paramMap: " + paramMap);
		
		// 개별 항목 로그
		System.out.println("psDaedae: " + paramMap.get("psDaedae"));
		System.out.println("nyeondo: " + paramMap.get("nyeondo"));
		System.out.println("gwajeongGb: " + paramMap.get("gwajeongGb"));
		System.out.println("chasu: " + paramMap.get("chasu"));
		System.out.println("gwamokCd: " + paramMap.get("gwamokCd"));
		System.out.println("gwajeCd: " + paramMap.get("gwajeCd"));
		System.out.println("sebuGwajeCd: " + paramMap.get("sebuGwajeCd"));
		System.out.println("startDate: " + paramMap.get("startDate"));
		System.out.println("endDate: " + paramMap.get("endDate"));

		System.out.println("paramMap : " + paramMap);
		
		// 단일 객체 넘기면 여기도 단일로
		List<Map<String, Object>> paramMapList = new ArrayList<>();
		paramMapList.add(paramMap);

		resultMap = updateSeongjuckDateChangeService.saveSeongjuckDateChange2(paramMapList);

		return resultMap;
	}
	
	
	@RequestMapping(value ="/assessment/assessment/grade/updateSeongjuckDateChange3.do")
	public @ResponseBody ReturnHashMap updateSeongjuckDateChange2(@RequestParam Map<String, Object> paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg", "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		
		// 전체 paramMap 로그
		System.out.println("==== [updateSeongjuckDateChange] paramMap 전체 ====");
		System.out.println("paramMap: " + paramMap);
		
		// 개별 항목 로그
		System.out.println("psDaedae: " + paramMap.get("psDaedae"));
		System.out.println("nyeondo: " + paramMap.get("nyeondo"));
		System.out.println("gwajeongGb: " + paramMap.get("gwajeongGb"));
		System.out.println("chasu: " + paramMap.get("chasu"));
		System.out.println("gwamokCd: " + paramMap.get("gwamokCd"));
		System.out.println("gwajeCd: " + paramMap.get("gwajeCd"));
		System.out.println("sebuGwajeCd: " + paramMap.get("sebuGwajeCd"));

		System.out.println("paramMap : " + paramMap);
		
		// 단일 객체 넘기면 여기도 단일로
		List<Map<String, Object>> paramMapList = new ArrayList<>();
		paramMapList.add(paramMap);

		resultMap = updateSeongjuckDateChangeService.processDeleteAndUpdate(paramMapList);
		
		return resultMap;
	}
}
