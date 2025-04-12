package kr.mil.ncoa.common.vo;

import java.io.Serializable;
import java.util.HashMap;

import egovframework.rte.psl.dataaccess.util.EgovMap;
import kr.mil.ncoa.common.util.StringUtil;
import lombok.Getter;
import lombok.Setter;
import twitter4j.JSONObject;

@Getter
@Setter
public class LoginUserVO implements Serializable {

	private static final long serialVersionUID = 3170560680125376051L;

	String userId     			= null;	  // 사용자ID
	String userNm     			= null;   // 사용자명
	String userGb     			= null;   // 사용자구분
	String gunbeon    			= null;   // 군번
	String buseoCd    			= null;   // 부서코드
	String buseoNm    			= null;   // 부서명
	String gyegeupCd  			= null;   // 계급코드
	String jikchaekCd 			= null;   // 직책코드
	String gyegeupNm  			= null;   // 계급명
	String jikchaekNm 			= null;   // 직책명
	String birthDt    			= null;   // 생년월일
	String htel       			= null;   // 전화번호
	String sexCd      			= null;   // 성별
	String sagwanNo   			= null;   // 사봔번호
	String logConn    			= null;   // 로그저장범위(접속)
	String logExport  			= null;   // 로그저장범위(다운로드)
	String logPrint   			= null;   // 로그저장범위(출력)
	String logMenu    			= null;   // 로그저장범위(메뉴접속)
	String hakgunChkYn			= null;   // 학군단체크여부
	String adminYn	  			= null;   // 관리자여부
	String rntcYn	  			= null;   // 학군단사용자여부
	String assessmentAdminYn	= null;   // 평가업무관리자여부
	String educationAdminYn		= null;   // 교육훈련업무관리자여부
	
    public void setAllMap(EgovMap userInfo) {
    	this.userId     		= StringUtil.nvl( userInfo.get("userId"     		), "" );
    	this.userNm     		= StringUtil.nvl( userInfo.get("userNm"     		), "" );
    	this.userGb     		= StringUtil.nvl( userInfo.get("userGb"     		), "" );
    	this.gunbeon    		= StringUtil.nvl( userInfo.get("gunbeon"    		), "" );
    	this.buseoCd    		= StringUtil.nvl( userInfo.get("buseoCd"    		), "" );
    	this.buseoNm    		= StringUtil.nvl( userInfo.get("buseoNm"    		), "" );
    	this.gyegeupCd  		= StringUtil.nvl( userInfo.get("gyegeupCd"  		), "" );
    	this.jikchaekCd 		= StringUtil.nvl( userInfo.get("jikchaekCd" 		), "" );
    	this.gyegeupNm  		= StringUtil.nvl( userInfo.get("gyegeupNm"  		), "" );
    	this.jikchaekNm 		= StringUtil.nvl( userInfo.get("jikchaekNm" 		), "" );
    	this.birthDt    		= StringUtil.nvl( userInfo.get("birthDt"    		), "" );
    	this.htel       		= StringUtil.nvl( userInfo.get("htel"       		), "" );
    	this.sexCd      		= StringUtil.nvl( userInfo.get("sexCd"      		), "" );
    	this.sagwanNo   		= StringUtil.nvl( userInfo.get("sagwanNo"   		), "" );
    	this.logConn    		= StringUtil.nvl( userInfo.get("logConn"    		), "" );
    	this.logExport  		= StringUtil.nvl( userInfo.get("logExport"  		), "" );
    	this.logPrint   		= StringUtil.nvl( userInfo.get("logPrint"   		), "" );
    	this.logMenu    		= StringUtil.nvl( userInfo.get("logMenu"    		), "" );
    	this.hakgunChkYn		= StringUtil.nvl( userInfo.get("hakgunChkYn"		), "" );
    	this.adminYn    		= StringUtil.nvl( userInfo.get("adminYn"    		), "" );
    	this.rntcYn     		= StringUtil.nvl( userInfo.get("rntcYn"     		), "" );
    	this.assessmentAdminYn	= StringUtil.nvl( userInfo.get("assessmentAdminYn"  ), "" );
    	this.educationAdminYn	= StringUtil.nvl( userInfo.get("educationAdminYn"  ), "" );
    }
    
    public HashMap<String, String> toMap() {
    	HashMap<String, String> resultMap = new HashMap<String, String>();
    	
        resultMap.put( "userId"     		, userId     		);
        resultMap.put( "userNm"     		, userNm     		);
        resultMap.put( "userGb"     		, userGb     		);
        resultMap.put( "gunbeon"    		, gunbeon    		);
        resultMap.put( "buseoCd"    		, buseoCd    		);
        resultMap.put( "buseoNm"    		, buseoNm    		);
        resultMap.put( "gyegeupCd"  		, gyegeupCd  		);
        resultMap.put( "jikchaekCd" 		, jikchaekCd 		);
        resultMap.put( "gyegeupNm"  		, gyegeupNm  		);
        resultMap.put( "jikchaekNm" 		, jikchaekNm 		);
        resultMap.put( "birthDt"    		, birthDt    		);
        resultMap.put( "htel"       		, htel       		);
        resultMap.put( "sexCd"      		, sexCd      		);
        resultMap.put( "sagwanNo"   		, sagwanNo   		);
        resultMap.put( "logConn"    		, logConn    		);
        resultMap.put( "logExport"  		, logExport  		);
        resultMap.put( "logPrint"   		, logPrint   		);
        resultMap.put( "logMenu"    		, logMenu    		);
        resultMap.put( "hakgunChkYn"		, hakgunChkYn		);
        resultMap.put( "adminYn"    		, adminYn			);
        resultMap.put( "rntcYn"     		, rntcYn			);
        resultMap.put( "assessmentAdminYn"	, assessmentAdminYn	);
        resultMap.put( "educationAdminYn"	, educationAdminYn	);
        
    	return resultMap;
    }
    
    @SuppressWarnings("unchecked")
	public JSONObject toJson() {
    	JSONObject resultJson = new JSONObject();
    	
        resultJson.put( "userId"     		, userId     		);
        resultJson.put( "userNm"     		, userNm     		);
        resultJson.put( "userGb"     		, userGb     		);
        resultJson.put( "gunbeon"   		, gunbeon    		);
        resultJson.put( "buseoCd"    		, buseoCd    		);
        resultJson.put( "buseoNm"    		, buseoNm    		);
        resultJson.put( "gyegeupCd"  		, gyegeupCd  		);
        resultJson.put( "jikchaekCd" 		, jikchaekCd 		);
        resultJson.put( "gyegeupNm"  		, gyegeupNm  		);
        resultJson.put( "jikchaekNm" 		, jikchaekNm 		);
        resultJson.put( "birthDt"    		, birthDt    		);
        resultJson.put( "htel"       		, htel       		);
        resultJson.put( "sexCd"      		, sexCd      		);
        resultJson.put( "sagwanNo"  		, sagwanNo   		);
        resultJson.put( "logConn"    		, logConn    		);
        resultJson.put( "logExport"  		, logExport  		);
        resultJson.put( "logPrint"   		, logPrint   		);
        resultJson.put( "logMenu"    		, logMenu    		);
        resultJson.put( "hakgunChkYn"		, hakgunChkYn		);
        resultJson.put( "adminYn"    		, adminYn			);
        resultJson.put( "rntcYn"     		, rntcYn			);
        resultJson.put( "assessmentAdminYn"	, assessmentAdminYn	);
        resultJson.put( "educationAdminYn"	, educationAdminYn	);

    	return resultJson;
    }

}
