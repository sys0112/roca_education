package kr.mil.ncoa.reserve.supervisor.assessment.web;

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
import kr.mil.ncoa.reserve.supervisor.assessment.service.SumMngService;

@Controller
public class SumMngController {
	
	@Resource(name = "reserveSumMngService")
	private SumMngService sumMngService;
	
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	// 임관지원 연명부 화면 
	@SuppressWarnings("unchecked")
	@RequestMapping(value ="/reserve/supervisor/assessment/sumMng.do")
	public String commissionedList(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {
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
		
		// 판정구분 리스트 가져오기(RA010)
		paramMap.put("daeCd", "MA110");
		paramMap.put("sayongYn", "Y");
		ReturnHashMap panjeongGbMap = commonService.selectCommonCodeList(paramMap);
		if (panjeongGbMap != null && panjeongGbMap.containsKey("resultList")) {
			model.addAttribute("panjeongGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) panjeongGbMap.get("resultList") ));
		}
		
        return "reserve/supervisor/assessment/sumMng";
    }
	
	// 편성반 리스트 가져오기 
	@RequestMapping(value ="/reserve/supervisor/assessment/sumMng/selectPsBanList.do")
	public @ResponseBody ReturnHashMap selectPsBanList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = sumMngService.selectPsBanList(paramMap);
		
		return resultMap;
	}
	
	@RequestMapping(value ="/reserve/supervisor/assessment/sumMng/selectHunryeonList.do")
	public @ResponseBody ReturnHashMap selectHunryeonList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = sumMngService.selectHunryeonList(paramMap);
		
		return resultMap;
	}
	
	@RequestMapping(value ="/reserve/supervisor/assessment/sumMng/selectBaejeom.do")
	public @ResponseBody ReturnHashMap selectBaejeom(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = sumMngService.selectBaejeom(paramMap);
		
		return resultMap;
	}
	
	// 과정별 평가과목 리스트 가져오기 
	@RequestMapping(value ="/reserve/supervisor/assessment/sumMng/selectJeomsulList.do")
	public @ResponseBody ReturnHashMap selectJeomsulList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = sumMngService.selectJeomsulList(paramMap);
		
		return resultMap;
	}
	
	// 평가과목 저장
	@RequestMapping(value ="/reserve/supervisor/assessment/sumMng/saveSumMng.do")
	public @ResponseBody ReturnHashMap saveSumMng(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}

		resultMap = sumMngService.saveSumMng(paramMapList);

		return resultMap;
	}
	
	// 성적집계 전 체크 
	@RequestMapping(value ="/reserve/supervisor/assessment/sumMng/checkSeongjeok.do")
	public @ResponseBody ReturnHashMap checkSuryo(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = sumMngService.checkSeongjeok(paramMap);
		
		return resultMap;
	}
	
	// 성적집계 
	@RequestMapping(value ="/reserve/supervisor/assessment/sumMng/totSeongjeok.do")
	public @ResponseBody ReturnHashMap totSeongjeok(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = sumMngService.totSeongjeok(paramMap);
		
		return resultMap;
	}
}
