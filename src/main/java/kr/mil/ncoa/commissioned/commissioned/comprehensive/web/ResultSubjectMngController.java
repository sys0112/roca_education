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

import kr.mil.ncoa.commissioned.commissioned.comprehensive.service.ResultSubjectMngService;

@Controller
public class ResultSubjectMngController {
	
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	@Resource(name = "commissionedResultSubjectMngService")
	private ResultSubjectMngService resultSubjectMngService;
	
	//평가과목 관리 화면
	@SuppressWarnings("unchecked")
	@RequestMapping(value = {"/commissioned/commissioned/comprehensive/resultSubjectMng.do"})
	public String inqueryPeople(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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
		
		List<Map<String, Object>> s_hwakjeongYnList = new ArrayList<>();

		Map<String, Object> itemAll = new HashMap<>();
		itemAll.put("code", "");
		itemAll.put("name", "전체");
		s_hwakjeongYnList.add(itemAll);

		Map<String, Object> itemYes = new HashMap<>();
		itemYes.put("code", "Y");
		itemYes.put("name", "확정");
		s_hwakjeongYnList.add(itemYes);

		Map<String, Object> itemNo = new HashMap<>();
		itemNo.put("code", "N");
		itemNo.put("name", "미확정자");
		s_hwakjeongYnList.add(itemNo);

		model.addAttribute("s_hwakjeongYnList", CommonUtil.convertListToJson(s_hwakjeongYnList));
		
		// 판정방법  리스트 가져오기(AA210)
	    paramMap.put("daeCd", "GC110");
	    paramMap.put("sayongYn", "Y");
	    ReturnHashMap panjeongGbMap = commonService.selectCommonCodeList(paramMap);
	    if (panjeongGbMap != null && panjeongGbMap.containsKey("resultList")) {
	        model.addAttribute("panjeongGbList", CommonUtil.convertListToJson((List<Map<String, Object>>) panjeongGbMap.get("resultList")));
	    }
		
		return "/commissioned/commissioned/comprehensive/resultSubjectMng";
	}
	
	//
	@RequestMapping(value ="/commissioned/commissioned/comprehensive/resultSubjectMng/selectHangmokCdList.do")
	public @ResponseBody ReturnHashMap selectHangmokCdList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = resultSubjectMngService.selectHangmokCdList(paramMap);
		
		return resultMap;
	}
	
	// 대대,학군단별 리스트 가져오기 
	@RequestMapping(value ="/commissioned/commissioned/comprehensive/resultSubjectMng/selectSubjectList.do")
	public @ResponseBody ReturnHashMap selectSubjectList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = resultSubjectMngService.selectSubjectList(paramMap);
		return resultMap;
	}
	
	@RequestMapping(value ="/commissioned/commissioned/comprehensive/resultSubjectMng/selectPyeonggaList.do")
	public @ResponseBody ReturnHashMap selectPyeonggaList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = resultSubjectMngService.selectPyeonggaList(paramMap);
		return resultMap;
	}
	
	// 
	@RequestMapping(value ="/commissioned/commissioned/comprehensive/resultSubjectMng/selectPyeonggaResultList.do")
	public @ResponseBody ReturnHashMap selectPyeonggaResultList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = resultSubjectMngService.selectPyeonggaResultList(paramMap);
		return resultMap;
	}
	
	// 
	@RequestMapping(value ="/commissioned/commissioned/comprehensive/resultSubjectMng/checkHwakjeongCount.do")
	public @ResponseBody ReturnHashMap checkHwakjeongCount(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = resultSubjectMngService.checkHwakjeongCount(paramMap);
		return resultMap;
	}
	
	// 
	@RequestMapping(value ="/commissioned/commissioned/comprehensive/resultSubjectMng/updateHwakjeong.do")
	public @ResponseBody ReturnHashMap updateHwakjeong(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = resultSubjectMngService.updateHwakjeong(paramMap);
		return resultMap;
	}
	
	// 
	@RequestMapping(value ="/commissioned/commissioned/comprehensive/resultSubjectMng/checkCancelCount.do")
	public @ResponseBody ReturnHashMap checkCancelCount(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = resultSubjectMngService.checkCancelCount(paramMap);
		return resultMap;
	}
	
	// 
	@RequestMapping(value ="/commissioned/commissioned/comprehensive/resultSubjectMng/HwakjeongCalcel.do")
	public @ResponseBody ReturnHashMap HwakjeongCalcel(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = resultSubjectMngService.HwakjeongCalcel(paramMap);
		return resultMap;
	}
	
	// 엑셀 업로드
	@PostMapping(value ="/commissioned/commissioned/comprehensive/resultSubjectMng/uploadExcel.do")
	public @ResponseBody ReturnHashMap uploadExcel(@RequestPart(value = "jsonData") Map<String, Object> paramMap,
            									   @RequestPart(value = "file", required = false) MultipartFile file) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		resultMap = resultSubjectMngService.uploadExcel(paramMap, file);
		return resultMap;
	}
	
	// 평가과목별 과제목록 저장 
	@RequestMapping(value ="/commissioned/commissioned/comprehensive/resultSubjectMng/saveGwamok.do")
	public @ResponseBody ReturnHashMap saveGwamok(ParamMap paramMap, List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}

		resultMap = resultSubjectMngService.saveGwamok(paramMap, paramMapList);

		return resultMap;
	}
}
