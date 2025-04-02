package kr.mil.ncoa.commissioned.commissioned.completion.web;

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
import egovframework.rte.psl.dataaccess.util.EgovMap;
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

import kr.mil.ncoa.commissioned.commissioned.completion.service.PeopleMngService;

@Controller
public class PeopleMngController {
	
	@Resource(name = "commissionedPeopleMngService")
	private PeopleMngService peopleMngService;
	
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	// 과목별 교육샹 관리 
	@SuppressWarnings("unchecked")
	@RequestMapping(value ="/commissioned/commissioned/completion/peopleMng.do")
	public String registerTask(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			model.addAttribute("loginMessage", "세션이 종료되어 로그인 페이지로 이동합니다.");
			return "login/sessionExpired";
		}
		
		// 메뉴 접속로그 저장
		commonService.insertLogMenu(paramMap);

		// 메뉴정보 selectHakgundanList
		model.addAttribute("menuInfo", CommonUtil.convertMapToJson( paramMap.getMap() ));
		
		// 수료결과  리스트 가져오기(AA210)
	    paramMap.put("daeCd", "DC060");
	    paramMap.put("item02", "Y");
	    paramMap.put("sayongYn", "Y");
	    ReturnHashMap gyeolgwaMap = commonService.selectCommonCodeList(paramMap);
	    if (gyeolgwaMap != null && gyeolgwaMap.containsKey("resultList")) {
	        model.addAttribute("gyeolgwaList", CommonUtil.convertListToJson((List<Map<String, Object>>) gyeolgwaMap.get("resultList")));
	    }
        
        return "commissioned/commissioned/completion/peopleMng";
    }
	
	// 평가과목 리스트 가져오기 
	@RequestMapping(value ="/commissioned/commissioned/completion/peopleMng/selectSuryoList.do")
	public @ResponseBody ReturnHashMap selectSuryoList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = peopleMngService.selectSuryoList(paramMap);
		
		return resultMap;
	}
	
	// 대상자 생성 전 체크 
	@RequestMapping(value ="/commissioned/commissioned/completion/peopleMng/checkSuryo.do")
	public @ResponseBody ReturnHashMap checkSuryo(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = peopleMngService.checkSuryo(paramMap);
		
		return resultMap;
	}
	
	// 대상자 생성 
	@RequestMapping(value ="/commissioned/commissioned/completion/peopleMng/createSuryo.do")
	public @ResponseBody ReturnHashMap createSuryo(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = peopleMngService.createSuryo(paramMap);
		
		return resultMap;
	}
	
	// 대상자 생성 
	@RequestMapping(value ="/commissioned/commissioned/completion/peopleMng/totSeongjeok.do")
	public @ResponseBody ReturnHashMap totSeongjeok(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = peopleMngService.totSeongjeok(paramMap);
		
		return resultMap;
	}
	
	// 평가과목 저장
	@RequestMapping(value ="/commissioned/commissioned/completion/peopleMng/savePeopleMng.do")
	public @ResponseBody ReturnHashMap savePeopleMng(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}

		resultMap = peopleMngService.savePeopleMng(paramMapList);

		return resultMap;
	}

}
