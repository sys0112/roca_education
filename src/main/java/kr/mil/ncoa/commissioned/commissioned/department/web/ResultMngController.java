package kr.mil.ncoa.commissioned.commissioned.department.web;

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

import kr.mil.ncoa.commissioned.commissioned.department.service.ResultMngService;

@Controller
public class ResultMngController {
	
	@Resource(name = "commissionedResultMngService")
	private ResultMngService resultMngService;
	
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	// 수료처리 화면 
	@SuppressWarnings("unchecked")
	@RequestMapping(value ="/commissioned/commissioned/department/resultMng.do")
	public String registerTask(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {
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
		
		// 배정병과  리스트 가져오기(GC010)
	    paramMap.put("daeCd", "GC010");
	    paramMap.put("sayongYn", "Y");
	    ReturnHashMap rstByeonggwaCdMap = commonService.selectCommonCodeList(paramMap);
	    if (rstByeonggwaCdMap != null && rstByeonggwaCdMap.containsKey("resultList")) {
	        model.addAttribute("rstByeonggwaCdList", CommonUtil.convertListToJson((List<Map<String, Object>>) rstByeonggwaCdMap.get("resultList")));
	    }
		
        return "commissioned/commissioned/department/resultMng";
    }
	
	// 병과병 인원 리스트 가져오기
	@RequestMapping(value ="/commissioned/commissioned/department/resultMng/selectByeonggwaList.do")
	public @ResponseBody ReturnHashMap selectByeonggwaList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = resultMngService.selectByeonggwaList(paramMap);
		
		return resultMap;
	}
	
	// 병과분류 리스트 가져오기 
	@RequestMapping(value ="/commissioned/commissioned/department/resultMng/selectByeonggwaSincheongList.do")
	public @ResponseBody ReturnHashMap selectByeonggwaSincheongList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = resultMngService.selectByeonggwaSincheongList(paramMap);
		
		return resultMap;
	}
	
	// 병과분류 저장
	@RequestMapping(value ="/commissioned/commissioned/department/resultMng/saveResultMng.do")
	public @ResponseBody ReturnHashMap saveResultMng(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}

		resultMap = resultMngService.saveResultMng(paramMapList);

		return resultMap;
	}
}
