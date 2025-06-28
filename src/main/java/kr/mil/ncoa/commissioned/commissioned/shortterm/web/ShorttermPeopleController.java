package kr.mil.ncoa.commissioned.commissioned.shortterm.web;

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

import kr.mil.ncoa.commissioned.commissioned.shortterm.service.ShorttermPeopleService;

@Controller
public class ShorttermPeopleController {

	@Resource(name = "CommonService")
	private CommonService commonService;

	@Resource(name = "commissionedShorttermPeopleService")
	private ShorttermPeopleService shorttermPeopleService;
	
	// 학사/단기 적부심의 임관심의 대상자 
	@RequestMapping(value ="/commissioned/commissioned/shortterm/shorttermPeople.do")
	public String shorttermPeople(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {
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
		
        return "commissioned/commissioned/shortterm/shorttermPeople";
    }
	
	// 리스트 조회
	@RequestMapping(value ="/commissioned/commissioned/school/shorttermPeople/selectList.do")
	public @ResponseBody ReturnHashMap selectList(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		// resultMap = shorttermPeopleService.saveResultMng(paramMapList);
		return resultMap;
	}

	// 상태 조회
	@RequestMapping(value ="/commissioned/commissioned/school/shorttermPeople/selectState.do")
	public @ResponseBody ReturnHashMap selectState(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		// resultMap = shorttermPeopleService.selectState(paramMapList);
		return resultMap;	
	}	


	// 조회 의견서 작성기간 조회
	@RequestMapping(value ="/commissioned/commissioned/school/shorttermPeople/selectWriteOpinionRange.do")
	public @ResponseBody ReturnHashMap selectWriteOpinionRange(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		// resultMap = shorttermPeopleService.selectWriteOpinionDate(paramMapList);
		return resultMap;
	}
			
	@RequestMapping(value ="/commissioned/commissioned/school/shorttermPeople/selectWriteOpinionDate.do")
	public @ResponseBody ReturnHashMap selectWriteOpinionDate(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		// resultMap = shorttermPeopleService.selectWriteOpinionDate(paramMapList);
		return resultMap;
	}
	

	// 일괄적용 작성내역 조회
	@RequestMapping(value ="/commissioned/commissioned/school/shorttermPeople/selectBatchApplyWriteOpinion.do")
	public @ResponseBody ReturnHashMap selectBatchApplyWriteOpinion(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		// resultMap = shorttermPeopleService.selectBatchApplyWriteOpinion(paramMapList);
		return resultMap;
	}

	// 일괄적용 포함내역 조회
	@RequestMapping(value ="/commissioned/commissioned/school/shorttermPeople/selectBatchApplyInclude.do")
	public @ResponseBody ReturnHashMap selectBatchApplyInclude(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		// resultMap = shorttermPeopleService.selectBatchApplyInclude(paramMapList);
		return resultMap;
	}
	
	// 일괄적용 누락내역 조회	
	@RequestMapping(value ="/commissioned/commissioned/school/shorttermPeople/selectBatchApplyMissing.do")
	public @ResponseBody ReturnHashMap selectBatchApplyMissing(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		// resultMap = shorttermPeopleService.selectBatchApplyMissing(paramMapList);		
		return resultMap;
	}

	// 일괄적용
	@RequestMapping(value ="/commissioned/commissioned/school/shorttermPeople/batchApply.do")
	public @ResponseBody ReturnHashMap batchApply(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		// resultMap = shorttermPeopleService.batchApply(paramMapList);
		return resultMap;
	}
}
