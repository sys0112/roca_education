package kr.mil.ncoa.commissioned.commissioned.school.web;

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
import kr.mil.ncoa.commissioned.commissioned.commissioned.service.PeopleMngedService;
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

import kr.mil.ncoa.commissioned.commissioned.school.service.SchoolWriteOpinionService;

@Controller
public class SchoolWriteOpinionController{
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	@Resource(name = "commissionedSchoolWriteOpinionService")
	private SchoolWriteOpinionService schoolWriteOpinionService;
	
	// 학군사관 적부심의 
	@RequestMapping(value ="/commissioned/commissioned/school/schoolWriteOpinion.do")
	public String schoolWriteOpinion(ParamMap paramMap, HttpServletRequest request,  HttpSession session, ModelMap model) throws Exception {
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
		
        return "commissioned/commissioned/school/schoolWriteOpinion";
    }
	
	// 리스트 조회
	@RequestMapping(value ="/commissioned/commissioned/school/schoolWriteOpinion/selectList.do")
	public @ResponseBody ReturnHashMap selectList(ParamMap paramMap) {
		System.out.println("전달되는 paramMap: " + paramMap);
		ReturnHashMap resultMap = new ReturnHashMap();
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = schoolWriteOpinionService.selectList(paramMap);
		
		return resultMap;
	}

	//상태 조회
	@RequestMapping(value ="/commissioned/commissioned/school/schoolWriteOpinion/selectState.do")
	public @ResponseBody ReturnHashMap selectState(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = schoolWriteOpinionService.selectWriteOpinionRange(paramMap);
		return resultMap;
	}	

	//조회 의견서 작성기간 조회
	@RequestMapping(value ="/commissioned/commissioned/school/schoolWriteOpinion/selectWriteOpinionRange.do")
	public @ResponseBody ReturnHashMap selectWriteOpinionRange(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = schoolWriteOpinionService.selectWriteOpinionRange(paramMap);
		return resultMap;
	}

	//조회 의견서 작성기간 조회
	@RequestMapping(value ="/commissioned/commissioned/school/schoolWriteOpinion/selectWriteOpinionDate.do")
	public @ResponseBody ReturnHashMap selectWriteOpinionDate(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		resultMap = schoolWriteOpinionService.selectWriteOpinionDate(paramMap);
		return resultMap;
	}

	//삭제 자료조회
	@RequestMapping(value ="/commissioned/commissioned/school/schoolWriteOpinion/selectDeleteItem.do")
	public @ResponseBody ReturnHashMap selectDeleteItem(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = schoolWriteOpinionService.selectDeleteItem(paramMap);
		return resultMap;
	}

	//삭제 자료조회
	@RequestMapping(value ="/commissioned/commissioned/school/schoolWriteOpinion/selectDeleteJejuleItem.do")
	public @ResponseBody ReturnHashMap selectDeleteJejuleItem(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		resultMap = schoolWriteOpinionService.selectDeleteJejuleItem(paramMap);
		return resultMap;
	}

	@RequestMapping(value ="/commissioned/commissioned/school/schoolWriteOpinion/selectBatchApplyWriteOpinion.do")
	public @ResponseBody ReturnHashMap selectBatchApplyWriteOpinion(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		resultMap = schoolWriteOpinionService.selectBatchApplyWriteOpinion(paramMap);
		return resultMap;
	}

	//제출 내역 조회
	@RequestMapping(value ="/commissioned/commissioned/school/schoolWriteOpinion/selectUpdateJejule.do")
	public @ResponseBody ReturnHashMap selectUpdateJejule(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		resultMap = schoolWriteOpinionService.selectUpdateJejule(paramMap);
		return resultMap;
	}

	//일괄적용
	@RequestMapping(value ="/commissioned/commissioned/school/schoolWriteOpinion/batchApply.do")
	public @ResponseBody ReturnHashMap batchApply(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");		
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = schoolWriteOpinionService.batchApply(paramMap);
		
		return resultMap;
	}
}
