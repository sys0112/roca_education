package kr.mil.ncoa.assessment.cadet.grade.web;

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
import kr.mil.ncoa.assessment.cadet.grade.service.RegisterOncampusService;
import kr.mil.ncoa.assessment.cadet.grade.service.RegisterTrainingService;
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

@Controller
public class RegisterTrainingController {
	
    @Resource(name = "assessmentRegisterTraining")
    private RegisterTrainingService registerTrainingService;
    
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	@SuppressWarnings("unchecked")
	@RequestMapping(value ="/assessment/cadet/grade/registerTraining.do")
	public String businessNoticeMng(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {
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
        
		// 확정여부  리스트 가져오기
		List<Map<String, Object>> resultList = new ArrayList<>();
    	// 확정여부 항목 추가
		Map<String, Object> item1 = new HashMap<>();
		item1.put("code", "Y");
		item1.put("name", "사용");
		resultList.add(item1);

		Map<String, Object> item2 = new HashMap<>();
		item2.put("code", "N");
		item2.put("name", "미사용");
		resultList.add(item2);
		model.addAttribute("gamjeomYnList", CommonUtil.convertListToJson(resultList));
		
		// 과제특성 리스트 가져오기(AA040)
		paramMap.put("daeCd", "AA140");
		paramMap.put("sayongYn", "Y");
		ReturnHashMap gajeomCdMap = commonService.selectCommonCodeList(paramMap);
		if (gajeomCdMap != null && gajeomCdMap.containsKey("resultList")) {
			model.addAttribute("gajeomCdList", CommonUtil.convertListToJson( (List<Map<String, Object>>) gajeomCdMap.get("resultList") ));
		}
		
        return "assessment/cadet/grade/registerTraining";
    }
	
	@RequestMapping(value ="/assessment/cadet/grade/registerTraining/selectSubjectList.do")
	public @ResponseBody ReturnHashMap selectSubjectList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerTrainingService.selectSubjectList(paramMap);

		return resultMap;
	}
	// 
	@RequestMapping(value ="/assessment/cadet/grade/registerTraining/selectRankList.do")
	public @ResponseBody ReturnHashMap selectRankList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerTrainingService.selectRankList(paramMap);

		return resultMap;
	}
	
	@RequestMapping(value ="/assessment/cadet/grade/registerTraining/selectFormData.do")
	public @ResponseBody ReturnHashMap selectFormData(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerTrainingService.selectFormData(paramMap);

		return resultMap;
	}
	// 
	@RequestMapping(value ="/assessment/cadet/grade/registerTraining/selectJeomsuList.do")
	public @ResponseBody ReturnHashMap selectJeomsuList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerTrainingService.selectJeomsuList(paramMap);

		return resultMap;
	}
	
	@RequestMapping(value ="/assessment/cadet/grade/registerTraining/selectRankValueList.do")
	public @ResponseBody ReturnHashMap selectRankValueList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerTrainingService.selectRankValueList(paramMap);

		return resultMap;
	}
	
	// 
	@RequestMapping(value ="/assessment/cadet/grade/registerTraining/saveJeomsu.do")
	public @ResponseBody ReturnHashMap saveJeomsu(List<Map<String, Object>> paramMapList) {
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

		resultMap = registerTrainingService.saveJeomsu(paramMapList);

		return resultMap;
	}
	
	@RequestMapping(value ="/assessment/cadet/grade/registerTraining/deleteJeomsu.do")
	public @ResponseBody ReturnHashMap deleteJeomsu(List<Map<String, Object>> paramMapList) {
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

		resultMap = registerTrainingService.deleteJeomsu(paramMapList);

		return resultMap;
	}
	//  
	@RequestMapping(value ="/assessment/cadet/grade/registerTraining/checkCnt.do")
	public @ResponseBody ReturnHashMap checkCnt(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerTrainingService.checkCnt(paramMap);
		
		return resultMap;
	}
	
	@RequestMapping(value ="/assessment/cadet/grade/registerTraining/JeomsuJechul.do")
	public @ResponseBody ReturnHashMap JeomsuJechul(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerTrainingService.JeomsuJechul(paramMap);
		
		return resultMap;
	}
	//
	@RequestMapping(value ="/assessment/cadet/grade/registerTraining/selectBaejeomBiyulList.do")
	public @ResponseBody ReturnHashMap selectBaejeomBiyulList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = registerTrainingService.selectBaejeomBiyulList(paramMap);

		return resultMap;
	}
}
