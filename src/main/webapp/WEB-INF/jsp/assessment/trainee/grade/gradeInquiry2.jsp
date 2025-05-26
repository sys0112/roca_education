<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:set var="now" value="<%=new java.util.Date() %>"/>
<c:set var="SYSDATE">
	<fmt:formatDate value="${now}" pattern="yyyy-MM-dd"/>
</c:set>

<!-- 평가 과목, 과제, 세부과제 모달 -->
<jsp:include page="./popup/objectionTaskManage.jsp" />


<div class="page-content" id="assessmentGradeInquiry" style="padding: 0.25rem 3px 3px 3px">
	<!--breadcrumb-->
	<div class="page-breadcrumb d-none d-sm-flex align-items-center mb-1">
		<div class="">
			<nav aria-label="breadcrumb">
				<ol class="breadcrumb mb-0 p-0">
					<li class="breadcrumb-item" style="font-size: 14px;"><i class="bx bx-home-alt"></i></li>
					<li class="breadcrumb-item" style="font-size: 14px;">${menuInfo.menuNm1}</li>
					<li class="breadcrumb-item" style="font-size: 14px;">${menuInfo.menuNm2}</li>
					<li class="breadcrumb-item" style="font-size: 14px;">${menuInfo.menuNm3}</li>
					<li class="breadcrumb-item" style="font-size: 14px;">${menuInfo.menuNm}</li>
				</ol>
			</nav>
		</div>
	</div>
	
	<div class="card mb-1" hidden>
		<div class="card-body px-3 py-2">
		  <!-- 첫 번째 줄 -->
		  <div class="row mb-2 g-2">
			<!-- 훈련년도 -->
			<input type="text" id="s_kname" name="s_kname" style="max-width: 200px;" class="form-control" placeholder="이름">

	  
			<!-- 버튼 -->
			<div class="col-md-auto">
			  <div class="d-flex gap-1">
				<button type="button" class="btn btn-sm btn-outline-primary" id="btnSelect012">
				  <i class="bx bx-search"></i> 조회
				</button>
				<button type="button" class="btn btn-sm btn-outline-primary" id="btnExcel01">
				  <i class="bx bx-spreadsheet"></i> 엑셀
				</button>
			  </div>
			</div>
		  </div>
		</div>
	  </div>
	  
	  
	  		<!-- 검색 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row align-items-center">
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>							
				</div>
			</div>
		</div>
	</div>

	
	    <!-- 기본 정보 -->
		  <table class="table table-bordered small" hidden>
		    <tbody>
		      <tr>
		        <td><strong>후보생번호</strong></td><td>0601020201</td>
		        <td><strong>주민등록번호</strong></td><td>830213-*******</td>
		        <td><strong>군번</strong></td><td class="table-primary"></td>
		      </tr>
		      <tr>
		        <td><strong>성명</strong></td><td>도도도</td>
		        <td><strong>성명(한문)</strong></td><td></td>
		        <td><strong>성명(영문)</strong></td><td class="table-primary"></td>
		      </tr>
		      <tr>
		        <td><strong>기수</strong></td><td>60</td>
		        <td><strong>교육기간</strong></td><td></td>
		        <td><strong>소속</strong></td><td>고려대(102)</td>
		      </tr>
		      <tr>
		        <td><strong>학군단</strong></td><td>고려대(102)</td>
		        <td><strong>학과(전공)</strong></td><td></td>
		        <td><strong>이메일</strong></td><td></td>
		      </tr>
		    </tbody>
		  </table>
	  
		  <!-- 평가과목 -->
	  <div class="col-12">
	    <div class="card mb-1">
	      <div class="card-body" style="padding: 8px;">
	        <div class="row align-items-center mb-2">
	         <div class="col-12 d-flex justify-content-between align-items-center">
			  <div class="d-flex align-items-center">
			    <div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
			    <div class="ms-1">개인성적조회</div>
			  </div>
			  <div class="d-flex align-items-center">
				  <div id="rowCnt01" class="me-3" hidden>총 0 건</div> <!-- 기존 me-2 → me-3 -->
				
				  <button type="button" class="btn btn-sm btn-outline-primary ms-2 me-2" id="btnObjection01" hidden>
				    <i class="bx bx-spreadsheet"></i> 이의제기 신청
				  </button>
				  
				  <button type="button" class="btn btn-sm btn-outline-primary ms-2 me-2" id="btnObjectionManage01">
				    <i class="bx bx-spreadsheet"></i> 이의제기
				  </button>
				
				  <button type="button" class="btn btn-sm btn-outline-primary ms-2" id="btnSelect01" hidden>
				    <i class="bx bx-search"></i> 조회
				  </button>
			</div>
			</div>
	        </div>
	        <div class="row align-items-center">
	          <div class="col-sm d-flex" id="assessmentGradeInquiry-myContainer01">
	            <div id="assessmentGradeInquiry-myGrid01" class="slick-container alpine-theme"></div>
	          </div>
	        </div>
	      </div>
	    </div>
	  </div>
</div>

<script>
/* jshint esversion : 6 */
//==================================================
// DOMContentLoaded
//==================================================
$(document).ready(function() {
	
	console.log("8888");
	//---------------------------------------------------
	// 메뉴정보 설정
	//---------------------------------------------------
	assessmentGradeInquiry.menuInfo = ${menuInfo};
	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	assessmentGradeInquiry.initGridAll();
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------

	



	
	// 조회
	$("#assessmentGradeInquiry").find("#btnSelect01").on("click", function() {
		assessmentGradeInquiry.selectList01();
	});
	
	// 엑셀
	$('#assessmentGradeInquiry').find("#btnExcel01").on("click", function() {
		assessmentGradeInquiry.excel01();
	});
	
	// 이의제기
	$('#assessmentGradeInquiry').find("#btnObjection01").on("click", function() {
		console.log("11144");
		assessmentGradeInquiry.objectionTask();
	});
	
	// 이의제기
	$('#assessmentGradeInquiry').find("#btnObjectionManage01").on("click", function() {
		console.log("11155");
		assessmentGradeInquiry.objectionTaskManage();
	});
	
	
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//assessmentInquerySubject.selectList01();
});

//커스텀 confirm 유틸
function showConfirmAsync(title, message, hideCancel = false) {
	return new Promise((resolve, reject) => {
		const $confirmModal = $("#confirmModal");

		// 버튼 초기화
		$confirmModal.find(".confirm").off("click").show();
		$confirmModal.find(".cancel, .btn-close, .btn-secondary").off("click").show(); // 기본은 다 보여줌

		// 텍스트 세팅
		$confirmModal.find(".modal-title").text(title);
		$confirmModal.find(".modal-body").html(message);

		// 취소 숨기기 모드인 경우
		if (hideCancel) {
			$confirmModal.find(".cancel, .btn-close, .btn-secondary").hide(); // ❌ 취소, X 버튼 숨김
		}

		// 이벤트 등록
		$confirmModal.find(".confirm").on("click", function () {
			$confirmModal.modal("hide");
			resolve(true);
		});
		$confirmModal.find(".cancel, .btn-close, .btn-secondary").on("click", function () {
			$confirmModal.modal("hide");
			reject(false);
		});

		$confirmModal.modal("show");
	});
}

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var assessmentGradeInquiry = {
	//---------------------------------------------------
	// 페이지 변수
	//---------------------------------------------------
	menuInfo : null,
	resizer01 : null,
	resizer02 : null,
	resizer03 : null,
	pagination01 : null,
	grid01 : null,
	grid02 : null,
	grid03 : null,
	dataView01 : null,
	dataView02 : null,
	dataView03 : null,
	data01 : {},
	data02 : {},
	data03 : {},
	columns01 : [],
	columns02 : [],
	columns03 : [],
	options01 : {
		editable: true,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		//createPreHeaderPanel: true,	// 헤더 grouping 사용하는 경우 true (default: false)
	    //showPreHeaderPanel: true,		// 단일행 헤더 grouping 사용인 경우 false, 2개행 헤더인 경우 true (default: false)
	    //preHeaderPanelHeight: 30,		// 2개행 헤더 사용하는 경우 상단 행 높이
		headerHeight: headerHeight*2,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,	
	},
	
	
	createHeaderRow01 : function() {
		var header = assessmentGradeInquiry.grid01.getHeader();
	    var headerColumnWidthDiff = assessmentGradeInquiry.grid01.getHeaderColumnWidthDiff();
	    const columns = assessmentGradeInquiry.grid01.getColumns();

		var preHeaderPanelElm = assessmentGradeInquiry.grid01.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${assessmentGradeInquiry.grid01.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#assessmentGradeInquiry").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#assessmentGradeInquiry").find("#" + m.id + "_colspan")[0]);
	    	}
	    	
    		if (m) {
        		if (lastColumnGroup === m.columnGroup && i>0) {
          			widthTotal += m.width;
          			headerElm.style.width = `\${widthTotal - headerColumnWidthDiff}px`;
        		} else {
            		widthTotal = m.width;
		            headerElm = document.createElement("div");
		            headerElm.className = "slick-group-header-span slick-group-header-cell slick-header-column";
		            headerElm.style.width = `\${m.width - headerColumnWidthDiff}px`;
		            headerElm.dataset.group = m.columnGroup || "";
	
		            const spanElm = document.createElement("span");
		            spanElm.className = "slick-column-name";
		            spanElm.textContent = m.columnGroupText || "";
		            headerElm.appendChild(spanElm);
		            if (spanElm.textContent == "") headerElm.classList.remove("slick-group-header-span");
		            preHeaderPanelElm.appendChild(headerElm);
		        }
		        
        		// 헤더 Merge 처리 시작
		        if (i>0 && m.headerColspan && lastColumnGroup != m.columnGroup) {
		        	// 병합 대상 첫번째 컬럼 정보
		        	var info = {"id": m.id, "left": $("#"+ assessmentGradeInquiry.grid01.getHeaderColumn(m.id).id).position().left};
		        	mergeStartInfo.push(info);
		        }
		        
		        if (m.headerColspan && (i == (columns.length-1) || m.columnGroup != columns[i+1].columnGroup)) {
		        	var mergeCol = headerElm.cloneNode(true);
		        	mergeCol.id = m.id + "_colspan";
		        	//mergeCol.classList.remove("slick-group-header-span");
		        	mergeCol.style.position = "absolute";
		        	//mergeCol.style.backgroundColor = "var(--alpine-header-bg-color,#f8f8f8)";
		        	mergeCol.style.left = mergeStartInfo.pop().left + "px";
		        	header.appendChild(mergeCol);
		        }
		        
		        if (m.headerColspan) {
		        	// 헤더 Merge 대상 컬럼인 경우  height, top 조정
		        	$("#"+ assessmentGradeInquiry.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ assessmentGradeInquiry.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
		        }
		        // 헤더 Merge 처리 끝		        

		        lastColumnGroup = m.columnGroup;
    		}
    	}
	},
	
	
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		assessmentGradeInquiry.initGrid01();
	},
	
	
	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01: function() {
    if (assessmentGradeInquiry.dataView01) assessmentGradeInquiry.dataView01.destroy();
    if (assessmentGradeInquiry.grid01) assessmentGradeInquiry.grid01.destroy();

    // Define the columns to match the fields in the resultList
    assessmentGradeInquiry.columns01 = [
    	{ id: "sunwi", name: "순위", field: "sunwi", minWidth: 60, cssClass: "text-center", resizable: false, sortable: false },
    	{ id: "gunbeon", name: "군번", field: "gunbeon", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "kname", name: "성명", field: "kname", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "sosokBudaeNm", name: "소속부대", field: "sosokBudaeNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "gyegeupNm", name: "계급", field: "gyegeupNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "sexCdNm", name: "성별", field: "sexCdNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "baejeom", name: "배점", field: "baejeom", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "jeomsu", name: "득점", field: "jeomsu", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	
    	{ id: 'gwaje1',  name: '지식', field: 'gwaje1', minWidth: 100, cssClass: "text-center", resizable: true, sortable: false, columnGroup: "학습활동평가"	,columnGroupText: "학습활동평가"	,headerColspan: true },
 	    { id: 'gwaje2',  name: '정신전력', field: 'gwaje2', minWidth: 100, cssClass: "text-center", resizable: true, sortable: false, columnGroup: "학습활동평가"	,columnGroupText: "학습활동평가"	,headerColspan: true },
 	    { id: 'gwaje3',  name: '군인성', field: 'gwaje3', minWidth: 100, cssClass: "text-center", resizable: true, sortable: false, columnGroup: "학습활동평가"	,columnGroupText: "학습활동평가"	,headerColspan: true },
 	    { id: 'gwaje4',  name: '체력측정', field: 'gwaje4', minWidth: 100, cssClass: "text-center", resizable: true, sortable: false, columnGroup: "학습활동평가"	,columnGroupText: "학습활동평가"	,headerColspan: true },
 	    { id: 'gwaje5',  name: '개인화기', field: 'gwaje5', minWidth: 100, cssClass: "text-center", resizable: true, sortable: false, columnGroup: "학습활동평가"	,columnGroupText: "학습활동평가"	,headerColspan: true },
 	    { id: 'gwaje6',  name: '핵 및 화생방 개인 보호', field: 'gwaje6', minWidth: 150, cssClass: "text-center", resizable: true, sortable: false, columnGroup: "학습활동평가"	,columnGroupText: "학습활동평가"	,headerColspan: true },
 	    { id: 'gwaje7',  name: '독도법', field: 'gwaje7', minWidth: 100, cssClass: "text-center", resizable: true, sortable: false, columnGroup: "학습활동평가"	,columnGroupText: "학습활동평가"	,headerColspan: true },
 	    { id: 'gwaje8',  name: '유격훈련', field: 'gwaje8', minWidth: 100, cssClass: "text-center", resizable: true, sortable: false, columnGroup: "학습활동평가"	,columnGroupText: "학습활동평가"	,headerColspan: true },
 	    { id: 'gwaje9',  name: '분대전투(공격)', field: 'gwaje9', minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, columnGroup: "학습활동평가"	,columnGroupText: "학습활동평가"	,headerColspan: true },
 	    { id: 'gwaje10', name: '분대전투(방어)', field: 'gwaje10', minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, columnGroup: "학습활동평가"	,columnGroupText: "학습활동평가"	,headerColspan: true},
 	    { id: 'gwaje11', name: '군사지식/규정', field: 'gwaje11', minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, columnGroup: "학습활동평가"	,columnGroupText: "학습활동평가"	,headerColspan: true },
 	    { id: 'gwaje12', name: '군사보안', field: 'gwaje12', minWidth: 100, cssClass: "text-center", resizable: true, sortable: false, columnGroup: "학습활동평가"	,columnGroupText: "학습활동평가"	,headerColspan: true },
 	    { id: 'gwaje13', name: '훈육평가', field: 'gwaje13', minWidth: 100, cssClass: "text-center", resizable: true, sortable: false, columnGroup: "훈육평가"	,columnGroupText: "훈육평가"	,headerColspan: true },
 	   
    	//{ id: "bigo", name: "비고", field: "bigo", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	];
    
    
    // Instantiate SlickGrid and SlickDataView
    assessmentGradeInquiry.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
    assessmentGradeInquiry.grid01 = new Slick.Grid("#assessmentGradeInquiry-myGrid01", assessmentGradeInquiry.dataView01, assessmentGradeInquiry.columns01, assessmentGradeInquiry.options01);
    assessmentGradeInquiry.grid01.setSelectionModel(new Slick.RowSelectionModel());

    // Resizer plugin for grid resizing
    assessmentGradeInquiry.resizer01 = new Slick.Plugins.Resizer({
        container: '#assessmentGradeInquiry-myContainer01',
        rightPadding: 0,
        bottomPadding: 90,
        minHeight: 180,
        minWidth: 300
    });
    assessmentGradeInquiry.grid01.registerPlugin(assessmentGradeInquiry.resizer01);
 	// 총 건수 초기화
    $('#assessmentGradeInquiry').find('#rowCnt01').text("총 0 건");
 	
  	//---------------------------------------------------
	// 그리드 이벤트 처리
	//---------------------------------------------------
		assessmentGradeInquiry.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
		assessmentGradeInquiry.grid01.updateRowCount();
		assessmentGradeInquiry.grid01.render();
		
		// 총 건수 표시
		$('#assessmentGradeInquiry').find('#rowCnt01').text("총 " + args.itemCount + " 건");
	});
  	
		 if (assessmentGradeInquiry.createHeaderRow01) assessmentGradeInquiry.createHeaderRow01();	
		    
		 // 헤더 grouping 관련 다시 그리기
			assessmentGradeInquiry.grid01.onRendered.subscribe(function (e, args) {
				assessmentGradeInquiry.createHeaderRow01();
			});
	},
	
	
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		
		// ✅ 훈련명 유효성 검사 여기 추가!
		
	    var ajaxOption = {
	        url : contextRoot + "/assessment/trainee/grade/selectGradeInquiryList.do",
	        data : { 
	        	s_kname: $('#assessmentGradeInquiry').find("#s_kname").val(),
	        },
	        success : assessmentGradeInquiry.selectListCallback01
	    };
	    ajaxRequest(ajaxOption);
	},
	
	selectListCallback01 : function(responseData, resultList) {
	    console.log("응답 데이터_selectGradeInquiryList:", responseData);  // 응답 데이터 확인
	    console.log("결과 리스트_selectGradeInquiryList:", resultList);    // 결과 리스트 확인
       
	    assessmentGradeInquiry.data01 = resultList;

	    for (var i = 0; i < assessmentGradeInquiry.data01.length; i++) {

	    	var item = assessmentGradeInquiry.data01[i];
	    	
	    	console.log("결과 리스트__item:", item); 
	    	
	    	assessmentGradeInquiry.data01[i].stat = "R";
	    	assessmentGradeInquiry.data01[i].id = "id_" + i;
	    	assessmentGradeInquiry.data01[i].no = i + 1; // Set the "No." field for display
	        
	    	  // 🟡 "지식" 항목 점수를 gwaje1 컬럼에 수동 매핑
	        if (item.pgHangmokGb === "지식") {
	            item.gwaje1 = item.psHangmokJeomsu;
	        }
	       
	    }

	    console.log("Mapped _selectGradeInquiryList:", assessmentGradeInquiry.data01); // Check the final mapped data
	    
	    assessmentGradeInquiry.dataView01.beginUpdate();
	    assessmentGradeInquiry.dataView01.setItems(assessmentGradeInquiry.data01);
	    assessmentGradeInquiry.dataView01.endUpdate();
	    
	    assessmentGradeInquiry.grid01.setFocus();
	    assessmentGradeInquiry.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// 이의제기 신청 버튼 클릭 이벤트
	//---------------------------------------------------
	objectionTask : function() {
		console.log("111144");
		// 모달 열면서 값 세팅
		var userNm2 = "${LoginUserVO.userNm}";
		var userNm = "표혜연";
		
		console.log(userNm, "rr");
		
		    objectionTaskModal.setParamItem({
		    	userNm: userNm,
		    });

	 // 이의제기 사유 조회 후 모달 오픈
	    $.ajax({
	        url : contextRoot + "/assessment/trainee/grade/selectGradeInquiryList.do",
	        data: { studentName: userNm },
	        success: function(response) {
	            console.log("이의", response);

	            // objectionReason이 있으면 세팅
	            if (response && response.resultList && response.resultList.length > 0) {
	                const item = response.resultList[0];
	                console.log("이의제기//", item);
	                $('#objectionTaskModal').find('#objectionReason').val(item.bigo || '');
	            } else {
	                // 없는 경우 빈칸 초기화
	                $('#objectionTaskModal').find('#objectionReason').val('');
	            }

	            // 반드시 Ajax 이후에 모달 오픈!
	            openModalPopup('objectionTaskModal');
	        }
	    });
		
	},
	
	
	//---------------------------------------------------
	// 이의제기 관리 버튼 클릭 이벤트
	//---------------------------------------------------
	objectionTaskManage : function() {
		console.log("111155");
		// 모달 열면서 값 세팅
		var userNm2 = "${LoginUserVO.userNm}";
		var userNm = "표혜연";
		
		console.log(userNm, "rr");
		

	
	    openModalPopup('objectionTaskManageModal');
	},
	
	
	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (assessmentGradeInquiry.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("평가점검표", assessmentGradeInquiry.grid01.getColumns(), assessmentGradeInquiry.dataView01.getItems(), assessmentGradeInquiry.menuInfo);
		}
	},
	
};



</script>	