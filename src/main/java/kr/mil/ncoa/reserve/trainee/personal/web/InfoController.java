package kr.mil.ncoa.reserve.trainee.personal.web;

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
import kr.mil.ncoa.reserve.trainee.personal.service.*;
import kr.mil.ncoa.assessment.cadet.traininggrade.service.PointMngService;
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

@Controller
public class InfoController {

	@Resource(name = "reserveInfoService")
	private InfoService InfoService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	@RequestMapping(value = "/reserve/trainee/personal/info.do")
	public String assessmentBasicMng(ParamMap paramMap, HttpServletRequest request, HttpSession session,
			ModelMap model) throws Exception {

		// 메뉴 접속로그 저장
		commonService.insertLogMenu(paramMap);

		// 메뉴정보
		model.addAttribute("menuInfo", CommonUtil.convertMapToJson(paramMap.getMap()));
		return "reserve/trainee/personal/info";
	}
	
	@RequestMapping(value = "/reserve/trainee/personal/info/selectHakjeokPopup.do")
	public @ResponseBody ReturnHashMap selectHakjeokPopup(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

//		 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg", "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}

		resultMap = InfoService.selectHakjeokPopup(paramMap);

		return resultMap;
	}
	
	@RequestMapping(value = "/reserve/trainee/personal/info/selectHakjeokList1.do")
	public @ResponseBody ReturnHashMap selectHakjeokList1(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

//		 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg", "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}

		resultMap = InfoService.selectHakjeokList1(paramMap);

		return resultMap;
	}
	
	@RequestMapping(value = "/reserve/trainee/personal/info/selectHakjeokList2.do")
	public @ResponseBody ReturnHashMap selectHakjeokList2(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

//		 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg", "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}

		resultMap = InfoService.selectHakjeokList2(paramMap);

		return resultMap;
	}
	
	@RequestMapping(value = "/reserve/trainee/personal/info/selectHakjeokList3.do")
	public @ResponseBody ReturnHashMap selectHakjeokList3(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

//		 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg", "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}

		resultMap = InfoService.selectHakjeokList3(paramMap);

		return resultMap;
	}
	
	@RequestMapping(value ="/reserve/trainee/personal/info/savetHakjeok.do")
	public @ResponseBody ReturnHashMap savetHakjeok(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		for(Map<String, Object> paramMap : paramMapList) {
		    System.out.println("paramMap : " + paramMap);
		}

		resultMap = InfoService.savetHakjeok(paramMapList);

		return resultMap;
	}
	
}
