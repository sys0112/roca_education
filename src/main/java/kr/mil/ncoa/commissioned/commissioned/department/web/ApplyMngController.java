package kr.mil.ncoa.commissioned.commissioned.department.web;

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
import kr.mil.ncoa.commissioned.commissioned.department.service.ApplyMngService;
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

@Controller
public class ApplyMngController {
	
	@Resource(name = "commissionedApplyMngService")
	private ApplyMngService applyMngService;
	
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	@RequestMapping(value ="/commissioned/commissioned/department/applyMng.do")
	public String applyMng(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {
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
		
		List<Map<String, Object>> s_jechulYnList = new ArrayList<>();

		Map<String, Object> itemAll = new HashMap<>();
		itemAll.put("code", "");
		itemAll.put("name", "전체");
		s_jechulYnList.add(itemAll);

		Map<String, Object> itemYes = new HashMap<>();
		itemYes.put("code", "Y");
		itemYes.put("name", "제출");
		s_jechulYnList.add(itemYes);

		Map<String, Object> itemNo = new HashMap<>();
		itemNo.put("code", "N");
		itemNo.put("name", "미제출");
		s_jechulYnList.add(itemNo);

		model.addAttribute("s_jechulYnList", CommonUtil.convertListToJson(s_jechulYnList));
		
        return "commissioned/commissioned/department/applyMng";
    }
	
	// 병과병 인원 리스트 가져오기
	@RequestMapping(value ="/commissioned/commissioned/department/applyMng/selectByeonggwaList.do")
	public @ResponseBody ReturnHashMap selectByeonggwaList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = applyMngService.selectByeonggwaList(paramMap);
		
		return resultMap;
	}

}
