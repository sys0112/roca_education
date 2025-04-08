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
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.com.cmm.util.EgovUserDetailsHelper;
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

import kr.mil.ncoa.commissioned.commissioned.comprehensive.service.PlanMngService;

@Controller
public class PlanMngController {
	
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	@Resource(name = "commissionedPlanMngService")
	private PlanMngService planMngService;
	
	// 코드관리 화면 
	@SuppressWarnings("unchecked")
	@RequestMapping(value = {"/commissioned/commissioned/comprehensive/planMng.do"})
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
		
		// 확정여부  리스트 가져오기
		List<Map<String, Object>> resultList = new ArrayList<>();
    	// 확정여부 항목 추가
		Map<String, Object> item1 = new HashMap<>();
		item1.put("code", "Y");
		item1.put("name", "확정");
		resultList.add(item1);

		Map<String, Object> item2 = new HashMap<>();
		item2.put("code", "N");
		item2.put("name", "미확정");
		resultList.add(item2);
		model.addAttribute("hwakjeongYnList", CommonUtil.convertListToJson(resultList));
		
		// 판정방법  리스트 가져오기(GC100)
	    paramMap.put("daeCd", "GC100");
	    paramMap.put("sayongYn", "Y");
	    ReturnHashMap pyeonggaGbMap = commonService.selectCommonCodeList(paramMap);
	    if (pyeonggaGbMap != null && pyeonggaGbMap.containsKey("resultList")) {
	        model.addAttribute("pyeonggaGbList", CommonUtil.convertListToJson((List<Map<String, Object>>) pyeonggaGbMap.get("resultList")));
	    }
		
		return "/commissioned/commissioned/comprehensive/planMng";
	}
	
	// 임관종합평가 계획 리스트 가져오기
	@RequestMapping(value ="/commissioned/commissioned/comprehensive/planMng/selectIpChasuList.do")
	public @ResponseBody ReturnHashMap selectIpChasuList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = planMngService.selectIpChasuList(paramMap);
		
		return resultMap;
	}
	
	// 첨부파일 리스트 가져오기
	@RequestMapping(value ="/commissioned/commissioned/comprehensive/planMng/selectFileList.do")
	public @ResponseBody ReturnHashMap selectFileList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = planMngService.selectFileList(paramMap);
		
		return resultMap;
	}
	
	// 첨부파일 리스트 가져오기
	@RequestMapping(value ="/commissioned/commissioned/comprehensive/planMng/selectIpIljeongList.do")
	public @ResponseBody ReturnHashMap selectIpIljeongList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = planMngService.selectIpIljeongList(paramMap);
		
		return resultMap;
	}

}
