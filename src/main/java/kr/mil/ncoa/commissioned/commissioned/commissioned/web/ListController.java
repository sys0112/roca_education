package kr.mil.ncoa.commissioned.commissioned.commissioned.web;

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
import kr.mil.ncoa.commissioned.commissioned.commissioned.service.ListService;

@Controller
public class ListController {
	
	@Resource(name = "commissionedListService")
	private ListService listService;
	
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	// 임관지원 연명부 화면 
	@SuppressWarnings("unchecked")
	@RequestMapping(value ="/commissioned/commissioned/commissioned/list.do")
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
		
		// 과정구분 리스트 가져오기(DC010)
		paramMap.put("daeCd", "DC010");
		paramMap.put("sayongYn", "Y");
		paramMap.put("item02", "Y");
		paramMap.put("item07", "Y");
		ReturnHashMap gwajeongGbMap = commonService.selectCommonCodeList(paramMap);
		if (gwajeongGbMap != null && gwajeongGbMap.containsKey("resultList")) {
			model.addAttribute("gwajeongGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) gwajeongGbMap.get("resultList") ));
		}
		
		// 최종임관여부 리스트 가져오기(DC060)
		paramMap.put("daeCd", "DC060");
		paramMap.put("sayongYn", "Y");
		paramMap.put("item02", "Y");
		ReturnHashMap gyeolgwaGbMap = commonService.selectCommonCodeList(paramMap);
		if (gyeolgwaGbMap != null && gyeolgwaGbMap.containsKey("resultList")) {
			model.addAttribute("gyeolgwaGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) gyeolgwaGbMap.get("resultList") ));
		}
		
		// 병과분류 리스트 가져오기(GC010)
		paramMap.put("daeCd", "GC010");
		ReturnHashMap byeonggwaCdMap = commonService.selectCommonCodeList(paramMap);
		if (byeonggwaCdMap != null && byeonggwaCdMap.containsKey("resultList")) {
			model.addAttribute("byeonggwaCdList", CommonUtil.convertListToJson( (List<Map<String, Object>>) byeonggwaCdMap.get("resultList") ));
		}
		
        return "commissioned/commissioned/commissioned/list";
    }
	
	// 임관성적 리스트 가져오기
	@RequestMapping(value ="/commissioned/commissioned/commissioned/list/selectImgwanList.do")
	public @ResponseBody ReturnHashMap selectImgwanList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = listService.selectImgwanList(paramMap);
		
		return resultMap;
	}

}
