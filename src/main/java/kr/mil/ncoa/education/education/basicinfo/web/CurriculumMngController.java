package kr.mil.ncoa.education.education.basicinfo.web;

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
import kr.mil.ncoa.education.education.basicinfo.service.CurriculumMngService;

@Controller
public class CurriculumMngController {

	@Resource(name = "educationCurriculumMngService")
	private CurriculumMngService curriculumMngService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 기수별 교육과정관리 화면
	@SuppressWarnings("unchecked")
	@RequestMapping(value = {"/education/education/basicinfo/curriculumMng.do"})
	public String codeMng(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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

		// 과정구분 리스트 가져오기(DC010)
		paramMap.put("daeCd", "DC010");
		paramMap.put("item02", "Y");
		ReturnHashMap gwajeongGbMap = commonService.selectCommonCodeList(paramMap);
		if (gwajeongGbMap != null && gwajeongGbMap.containsKey("resultList")) {
			model.addAttribute("gwajeongGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) gwajeongGbMap.get("resultList") ));
		}

		// 훈련과정 리스트 가져오기(EE010)
		paramMap.put("daeCd", "EE010");
		paramMap.put("item02", "Y");
		ReturnHashMap hunryeonGwajeongMap = commonService.selectCommonCodeList(paramMap);
		if (hunryeonGwajeongMap != null && hunryeonGwajeongMap.containsKey("resultList")) {
			model.addAttribute("hunryeonGwajeongList", CommonUtil.convertListToJson( (List<Map<String, Object>>) hunryeonGwajeongMap.get("resultList") ));
		}

		// 훈련구분 리스트 가져오기(EE020)
		paramMap.remove("item02");
		paramMap.put("daeCd", "EE020");
		ReturnHashMap hunryeonGbMap = commonService.selectCommonCodeList(paramMap);
		if (hunryeonGbMap != null && hunryeonGbMap.containsKey("resultList")) {
			model.addAttribute("hunryeonGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) hunryeonGbMap.get("resultList") ));
		}

		return "education/education/basicinfo/curriculumMng";
	}
	
	// 과정별 교육과목 및 배점 리스트 가져오기
	@RequestMapping(value ="/education/education/basicinfo/curriculumMng/selectCurriculumList.do")
	public @ResponseBody ReturnHashMap selectCurriculumList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = curriculumMngService.selectCurriculumList(paramMap);
		
		return resultMap;
	}

	// 과정별 교육과목 및 배점 삭제
	@RequestMapping(value ="/education/education/basicinfo/curriculumMng/deleteCurriculum.do")
	public @ResponseBody ReturnHashMap deleteCode(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = curriculumMngService.deleteCurriculum(paramMap);
		
		return resultMap;
	}

	// 과정별 교육과목 및 배점 저장
	@RequestMapping(value ="/education/education/basicinfo/curriculumMng/saveCurriculum.do")
	public @ResponseBody ReturnHashMap saveCode(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = curriculumMngService.saveCurriculum(paramMapList);

		return resultMap;
	}

	// 과정별 교육과목 및 배점 복사
	@RequestMapping(value ="/education/education/basicinfo/curriculumMng/copyCurriculum.do")
	public @ResponseBody ReturnHashMap copyCurriculum(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = curriculumMngService.copyCurriculum(paramMap);

		return resultMap;
	}
}
