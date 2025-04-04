package kr.mil.ncoa.cadet.personal.information.web;
 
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
import kr.mil.ncoa.cadet.personal.information.service.BasicinfoMngService;
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

@Controller
public class BasicinfoMngController {

	@Resource(name = "cadetBasicinfoMngService")
	private BasicinfoMngService basicinfoMngService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 개인 기초자료(학적) 화면
	@SuppressWarnings("unchecked")
	@RequestMapping(value = {"/cadet/personal/information/basicinfoMng.do"})
	public String basicinfoMng(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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

		// 선발구분 리스트 가져오기(DC080)
		paramMap.put("daeCd", "DC080");
		ReturnHashMap seonbalGbMap = commonService.selectCommonCodeList(paramMap);
		if (seonbalGbMap != null && seonbalGbMap.containsKey("resultList")) {
			model.addAttribute("seonbalGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) seonbalGbMap.get("resultList") ));
		}

		// 성별 리스트 가져오기(CS180)
		paramMap.put("daeCd", "CS180");
		paramMap.put("sayongYn", "Y");
		ReturnHashMap sexCdMap = commonService.selectCommonCodeList(paramMap);
		if (sexCdMap != null && sexCdMap.containsKey("resultList")) {
			model.addAttribute("sexCdList", CommonUtil.convertListToJson( (List<Map<String, Object>>) sexCdMap.get("resultList") ));
		}

		// 학적상태 리스트 가져오기(DC060)
		paramMap.put("daeCd", "DC060");
		paramMap.put("sayongYn", "Y");
		ReturnHashMap hakjeoksangtaeMap = commonService.selectCommonCodeList(paramMap);
		if (hakjeoksangtaeMap != null && hakjeoksangtaeMap.containsKey("resultList")) {
			model.addAttribute("hakjeoksangtaeList", CommonUtil.convertListToJson( (List<Map<String, Object>>) hakjeoksangtaeMap.get("resultList") ));
		}

		// 교육과정 리스트 가져오기(DC010)
		paramMap.put("daeCd", "DC010");
		paramMap.put("sayongYn", "Y");
		paramMap.put("item02", "Y");
		ReturnHashMap gwajeongGbMap = commonService.selectCommonCodeList(paramMap);
		if (gwajeongGbMap != null && gwajeongGbMap.containsKey("resultList")) {
			model.addAttribute("gwajeongGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) gwajeongGbMap.get("resultList") ));
		}

		return "/cadet/personal/information/basicinfoMng";
	}
	
	// 후보생 리스트 가져오기
	@RequestMapping(value ="/cadet/personal/information/basicinfoMng/selectCadetList.do")
	public @ResponseBody ReturnHashMap selectCadetList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = basicinfoMngService.selectCadetList(paramMap);
		
		return resultMap;
	}

	// 후보생 삭제
	@RequestMapping(value ="/cadet/personal/information/basicinfoMng/deleteCadet.do")
	public @ResponseBody ReturnHashMap deleteCadet(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = basicinfoMngService.deleteCadet(paramMap);
		
		return resultMap;
	}

	// 후보생 저장
	@RequestMapping(value ="/cadet/personal/information/basicinfoMng/saveCadet.do")
	public @ResponseBody ReturnHashMap saveCadet(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = basicinfoMngService.saveCadet(paramMapList);

		return resultMap;
	}
}
