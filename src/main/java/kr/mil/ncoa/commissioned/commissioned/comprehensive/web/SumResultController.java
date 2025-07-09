package kr.mil.ncoa.commissioned.commissioned.comprehensive.web;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestPart;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;

import egovframework.com.cmm.util.EgovUserDetailsHelper;
import kr.mil.ncoa.commissioned.commissioned.comprehensive.service.SumResultService;
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

@Controller
public class SumResultController {
	
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	@Resource(name = "commissionedSumResultService")
	private SumResultService sumResultService;
	
	//평가과목 관리 화면
	@SuppressWarnings("unchecked")
	@RequestMapping(value = {"/commissioned/commissioned/comprehensive/sumResult.do"})
	public String sumResult(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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
		
		// 판정방법 리스트 가져오기(CS180)
		paramMap.put("daeCd", "CS180");
		paramMap.put("sayongYn", "Y");
		ReturnHashMap sSexCdListMap = commonService.selectCommonCodeList(paramMap);
		System.out.println("sSexCdListMap : " + sSexCdListMap.toString());
		if (sSexCdListMap != null && sSexCdListMap.containsKey("resultList")) {
			List<Map<String, Object>> resultList = (List<Map<String, Object>>) sSexCdListMap.get("resultList");

			// "전체" 항목 추가
			Map<String, Object> allOption = new HashMap<>();
			allOption.put("code", "");
			allOption.put("name", "전체");
			allOption.put("shortName", "전체");
			resultList.add(0, allOption); // 맨 앞에 삽입

			// 다시 model에 셋팅
			model.addAttribute("s_sexCdList", CommonUtil.convertListToJson(resultList));
		}
		
		return "/commissioned/commissioned/comprehensive/sumResult";
	}
	
	@RequestMapping(value ="/commissioned/commissioned/comprehensive/sumResult/selectSubjectList.do")
	public @ResponseBody ReturnHashMap selectSubjectList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = sumResultService.selectSubjectList(paramMap);
		return resultMap;
	}
	// 
	@RequestMapping(value ="/commissioned/commissioned/comprehensive/sumResult/checkHwakjeongCount.do")
	public @ResponseBody ReturnHashMap checkHwakjeongCount(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = sumResultService.checkHwakjeongCount(paramMap);
		return resultMap;
	}
	
	// 
	@RequestMapping(value ="/commissioned/commissioned/comprehensive/sumResult/updateHwakjeong.do")
	public @ResponseBody ReturnHashMap updateHwakjeong(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = sumResultService.updateHwakjeong(paramMap);
		return resultMap;
	}
	
	// 
	@RequestMapping(value ="/commissioned/commissioned/comprehensive/sumResult/checkCancelCount.do")
	public @ResponseBody ReturnHashMap checkCancelCount(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = sumResultService.checkCancelCount(paramMap);
		return resultMap;
	}
	
	// 
	@RequestMapping(value ="/commissioned/commissioned/comprehensive/sumResult/HwakjeongCalcel.do")
	public @ResponseBody ReturnHashMap HwakjeongCalcel(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = sumResultService.HwakjeongCalcel(paramMap);
		return resultMap;
	}
}
