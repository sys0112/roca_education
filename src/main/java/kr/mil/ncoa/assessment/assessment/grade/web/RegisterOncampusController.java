package kr.mil.ncoa.assessment.assessment.grade.web;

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
import kr.mil.ncoa.assessment.assessment.grade.service.RegisterOncampusService;

@Controller
public class RegisterOncampusController {

    @Resource(name = "assessmentRegisterOncampus")
    private RegisterOncampusService registerOncampusService;

    @Resource(name = "CommonService")
    private CommonService commonService;

    @RequestMapping(value = "/assessment/assessment/grade/registerOncampus.do")
    public String businessNoticeMng(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {
        // 사용자권한 처리
        Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
        if (!isAuthenticated) {
            model.addAttribute("loginMessage", "세션이 종료되어 로그인 페이지로 이동합니다.");
            return "login/sessionExpired";
        }

        // 메뉴 접속로그 저장
        commonService.insertLogMenu(paramMap);

        // 메뉴정보
        model.addAttribute("menuInfo", CommonUtil.convertMapToJson(paramMap.getMap()));

        return "assessment/assessment/grade/registerOncampus";
    }

    @RequestMapping(value ="/assessment/assessment/grade/registerOncampus/selectSubjectList.do")
	public @ResponseBody ReturnHashMap selectSubjectList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		resultMap = registerOncampusService.selectSubjectList(paramMap);

		return resultMap;
	}

	@RequestMapping(value ="/assessment/assessment/grade/registerOncampus/selectRankList.do")
	public @ResponseBody ReturnHashMap selectRankList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		resultMap = registerOncampusService.selectRankList(paramMap);

		return resultMap;
	}

	@RequestMapping(value ="/assessment/assessment/grade/registerOncampus/selectFormData.do")
	public @ResponseBody ReturnHashMap selectFormData(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		resultMap = registerOncampusService.selectFormData(paramMap);

		return resultMap;
	}

	@RequestMapping(value ="/assessment/assessment/grade/registerOncampus/selectBajeomList.do")
	public @ResponseBody ReturnHashMap selectBajeomList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		resultMap = registerOncampusService.selectBajeomList(paramMap);

		return resultMap;
	}

	@RequestMapping(value ="/assessment/assessment/grade/registerOncampus/selectGradeList.do")
	public @ResponseBody ReturnHashMap selectGradeList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		resultMap = registerOncampusService.selectGradeList(paramMap);

		return resultMap;
	}

	@RequestMapping(value ="/assessment/assessment/grade/registerOncampus/selectStandardList.do")
	public @ResponseBody ReturnHashMap selectStandardList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		resultMap = registerOncampusService.selectStandardList(paramMap);

		return resultMap;
	}
}
