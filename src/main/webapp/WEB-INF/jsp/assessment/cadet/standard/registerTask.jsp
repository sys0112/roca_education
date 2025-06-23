<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<%-- 오늘날짜 yyyy-MM-dd --%>
<c:set var="now" value="<%=new java.util.Date() %>"/>
<c:set var="SYSDATE">
	<fmt:formatDate value="${now}" pattern="yyyy-MM-dd"/>
</c:set>

<!-- 평가 과목, 과제, 세부과제 복사 모달 -->
<jsp:include page="./popup/copyRegisterTask.jsp" />

<div class="page-content" id="assessmentRegisterTask" style="padding: 0.25rem 3px 3px 3px">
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
	<!--end breadcrumb-->

	<!-- 검색 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row align-items-center">
				<div class="col-sm-1">
					<input type="number" size="4" maxlength="4" value="${SYSDATE.substring(0, 4)}" class="form-control form-control-sm text-center" name="s_year" id="s_year" title="연도 입력" />
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="기수 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_hunryeonGb" id="s_hunryeonGb" title="교육대 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_jungdaeGb" id="s_jungdaeGb" title="중대 선택"></select>
				</div>
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnCopy01"><i class="bx bx-copy"></i>복사</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnExcel01"><i class="bx bx-spreadsheet"></i>엑셀</button>									
				</div>
			</div>
		</div>
	</div>
	
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row">
				<div class="col-sm-7">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">평가과목</div>
						</div>
						<div class="col-sm-6 text-end">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd02"><i class="bx bx-book-add"></i>신규</button>									
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave02"><i class="bx bx-save"></i>저장</button>									
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete02"><i class="bx bx-eraser"></i>삭제</button>									
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-12 d-flex" id="assessmentRegisterTask-myContainer01">
							<div id="assessmentRegisterTask-myGrid01" class="slick-container alpine-theme"></div>
						</div>
						<div id="assessmentRegisterTask-pagination01" class="tui-pagination"></div>
					</div>
				</div>
				<div class="col-sm-5">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">평가과목별 과제목록</div>
						</div>
						<div class="col-sm-6 text-end">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd03"><i class="bx bx-plus"></i>행추가</button>
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete03"><i class="bx bx-minus"></i>행삭제</button>
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave03"><i class="bx bx-save"></i>저장</button>									
						</div>
						<div class="col-sm text-end" id="rowCnt02">총 0 건</div>
					</div>
					<div class="card mb-1">
						<p>- 과목별 과제가 등록되어야만 평가점검표를 입력할 수 있습니다.</p>
						<p>- 본 화면에서는 '군사학과목'에 대해서만 관리할 수 있습니다.</p>
						<p>- 과제별 배점은 [평가점검표] 작성 시 입력된 배점의 합으로 자동 계산됩니다.</p>
					</div>
					<div class="row align-items-center">
						<div class="col-sm-12" id="assessmentRegisterTask-myContainer02">
							<div id="assessmentRegisterTask-myGrid02" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>		
</div>

<script>

$(document).ready(function() {
	//---------------------------------------------------
	// 메뉴정보 설정
	//---------------------------------------------------
	assessmentRegisterTask.menuInfo = ${menuInfo};
	
	
	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	
	// 과정구분
	$('#assessmentRegisterTask').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#assessmentRegisterTask').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'gisu'
		        ,s_year      : $('#assessmentRegisterTask').find("#s_year").val()
		        ,s_gwajeongGb: $('#assessmentRegisterTask').find("#s_gwajeongGb").val()
		        ,optionLabel : "기수 선택"
			});
   		}
	});
	
	// 훈련구분
    $('#assessmentRegisterTask').find('#s_hunryeonGb').setCommonCodeList({
	     daeCd       : 'EE020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "교육대 선택"
    	,callbackFunc : function() {
	    	// 중대 조회
		    $('#assessmentRegisterTask').find('#s_jungdaeGb').setCommonCodeList({
		    	daeCd       : 'EE160'
	    	    ,sayongYn	 : 'Y'
    	    	,item01      : $('#assessmentRegisterTask').find("#s_hunryeonGb").val()
	    	    ,optionLabel : "중대 선택"
			});
   		}
	});
	
	
	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	assessmentRegisterTask.panjeongMethodList = ${panjeongMethodList};
	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	assessmentRegisterTask.initGridAll();
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	$('#assessmentRegisterTask').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentRegisterTask').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#assessmentRegisterTask').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentRegisterTask').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 과정구분 변경
	$('#assessmentRegisterTask').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentRegisterTask').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#assessmentRegisterTask').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentRegisterTask').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 교육대 변경
	$('#assessmentRegisterTask').find("#s_hunryeonGb").on("change", function(e) {
		// 중대 select 설정
	    $('#assessmentRegisterTask').find('#s_jungdaeGb').setCommonCodeList({
	    	daeCd       : 'EE160'
    	    ,sayongYn	 : 'Y'
   	    	,item01      : $('#assessmentRegisterTask').find("#s_hunryeonGb").val()
    	    ,optionLabel : "중대 선택"
		});
	});
	// 조회
	$('#assessmentRegisterTask').find("#btnSelect01").on("click", function() {
		(async function() {
			try {
				await assessmentRegisterTask.selectList01();
			} catch (error) {
	            warningModal.show("에러", "데이터 조회 실패: " + error);
	            return;
	        }
		})();
	});
	//복사
	$('#assessmentRegisterTask').find("#btnCopy01").on("click", function() {
		assessmentRegisterTask.copy01();
	});
	// 엑셀
	$('#assessmentRegisterTask').find("#btnExcel01").on("click", function() {
		assessmentRegisterTask.excel01();
	});
	// 신규
	$('#assessmentRegisterTask').find("#btnAdd02").on("click", function() {
		assessmentRegisterTask.rowAdd02();
	});
	// 저장
	$('#assessmentRegisterTask').find("#btnSave02").on("click", function() {
		assessmentRegisterTask.dataSave02();
	});
	// 삭제
	$('#assessmentRegisterTask').find("#btnDelete02").on("click", function() {
		assessmentRegisterTask.rowDelete02();
	});
	// 행추가
	$('#assessmentRegisterTask').find("#btnAdd03").on("click", function() {
		assessmentRegisterTask.rowAdd03();
	});
	// 행삭제
	$('#assessmentRegisterTask').find("#btnDelete03").on("click", function() {
		assessmentRegisterTask.rowDelete03();
	});
	// 저장
	$('#assessmentRegisterTask').find("#btnSave03").on("click", function() {
		assessmentRegisterTask.dataSave03();
	});
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var assessmentRegisterTask = {
		menuInfo : null,
		resizer01 : null,
		resizer02 : null,
		grid01 : null,
		grid02 : null,
		dataView01 : null,
		dataView02 : null,
		data01 : {},
		data02 : {},
		columns01 : [],
		columns02 : [],
		options01 : {
			editable: true,
			enableAddRow: false,
			enableCellNavigation: true,
			enableColumnReorder: false,
			forceFitColumns: true,
			rowHeight: 30,
			headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		},
		options02 : {
			editable: true,
			enableAddRow: false,
			enableCellNavigation: true,
			enableColumnReorder: false,
			forceFitColumns: true,
			rowHeight: 30,
			headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		},
		// 그리드 SelectBox 목록 저장할 변수
		panjeongMethodList : [],
		
		initGridAll : function() {
			assessmentRegisterTask.initGrid01();
			assessmentRegisterTask.initGrid02();
		},
		
		initGrid01 : function() {
			if (assessmentRegisterTask.dataView01) assessmentRegisterTask.dataView01.destroy();
			if (assessmentRegisterTask.grid01) assessmentRegisterTask.grid01.destroy();
			
			assessmentRegisterTask.columns01 = [
			  	{id: "no"				,name: "No."	,field: "no"				,maxWidth: 40	,cssClass: "text-center",resizable: false	,sortable: false},
			  	{id: "gwamokGbNm"		,name: "과목구분"	,field: "gwamokGbNm"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "nyeondo"			,name: "연도"		,field: "nyeondo"			,minWidth: 100	,hidden: true},
			  	{id: "gwajeongGb"		,name: "과정구분"	,field: "gwajeongGb"		,minWidth: 100	,hidden: true},
			  	{id: "chasu"			,name: "훈련명"	,field: "chasu"				,minWidth: 100	,hidden: true},
			  	{id: "gwamokCd"			,name: "과목코드"	,field: "gwamokCd"			,minWidth: 60	,cssClass: "text-center"			,resizable: true	,sortable: false},
			  	{id: "btnSearchGwamok"	,name: "검색"		,field: "btnSearchGwamok"	,minWidth: 40	,cssClass: "text-center",resizable: false	,sortable: false							,formatter: Slick.Formatters.ButtonSearch},
			  	{id: "gwamokNm"			,name: "과목명"	,field: "gwamokNm"			,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "panjeongMethod"	,name: "판정방법"	,field: "panjeongMethod"	,minWidth: 80	,cssClass: ""			,resizable: true	,sortable: false	,editor: SelectEditor	,formatter: SelectFormatter	,dataSource: assessmentRegisterTask.panjeongMethodList	},
			  	{id: "gijunBiyul"		,name: "합격기준"	,field: "gijunBiyul"		,minWidth: 80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Integer},
			];
			
			// instantiate SlickGrid and SlickDataView
			assessmentRegisterTask.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
			assessmentRegisterTask.grid01 = new Slick.Grid("#assessmentRegisterTask-myGrid01", assessmentRegisterTask.dataView01, assessmentRegisterTask.columns01, assessmentRegisterTask.options01);
			assessmentRegisterTask.grid01.setSelectionModel(new Slick.RowSelectionModel());

			assessmentRegisterTask.resizer01 = new Slick.Plugins.Resizer({
		    	container: '#assessmentRegisterTask-myContainer01', // DOM element selector, can be an ID or a class name

		        // optionally define some padding and dimensions
		        rightPadding: 0,    // defaults to 0
		        bottomPadding: 30,  // defaults to 20
		        minHeight: 180,     // defaults to 180
		        minWidth: 300,      // defaults to 300

		        // you can also add some max values (none by default)
		        // maxHeight: 1000
		        // maxWidth: 2000
		    }
			// the 2nd argument is an object and is optional
		    // you could pass fixed dimensions, you can pass both height/width or a single dimension (passing both would obviously disable the auto-resize completely)
		    // for example if we pass only the height (as shown below), it will use a fixed height but will auto-resize only the width
		    // { height: 300 }
		  	);
			assessmentRegisterTask.grid01.registerPlugin(assessmentRegisterTask.resizer01);
			
			// 페이징 처리
		    assessmentRegisterTask.pagination01 = new tui.Pagination('#assessmentRegisterTask-pagination01', {
		        totalItems: 0,
		        itemsPerPage: 20,
		        visiblePages: 10
		    });
		    assessmentRegisterTask.dataView01.setPagingOptions({ pageSize: 20 });
		    assessmentRegisterTask.pagination01.on('beforeMove', function(eventData) {
				// 변경사항 반영
				assessmentRegisterTask.grid01.getEditController().commitCurrentEdit();
				assessmentRegisterTask.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
		    });
		  	
			// 총 건수 초기화
		    $('#assessmentRegisterTask').find('#rowCnt01').text("총 0 건");	    

			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			assessmentRegisterTask.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
				assessmentRegisterTask.grid01.updateRowCount();
				assessmentRegisterTask.grid01.render();
				
				// 총 건수 표시
				$('#assessmentRegisterTask').find('#rowCnt01').text("총 " + args.itemCount + " 건");
				assessmentRegisterTask.pagination01.reset(args.itemCount);
			});
			
			assessmentRegisterTask.dataView01.onRowsChanged.subscribe(function (e, args) {
				assessmentRegisterTask.grid01.invalidateRows(args.rows);
				assessmentRegisterTask.grid01.render();
			});
			
			assessmentRegisterTask.grid01.onSort.subscribe(function (e, args) {
			    sortCol = args.sortCol.field;
			    
			 	// using native sort with comparer
			    assessmentRegisterTask.dataView01.sort(comparer, args.sortAsc);
			 	// 첫 페이지로 이동
				assessmentRegisterTask.pagination01.movePageTo(1);
			});

			assessmentRegisterTask.grid01.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				var activePage = assessmentRegisterTask.pagination01.getCurrentPage();
				var activeRow = assessmentRegisterTask.grid01.activeRow + (assessmentRegisterTask.pagination01._options.itemsPerPage * (assessmentRegisterTask.pagination01.getCurrentPage() - 1));
				if (args.item.stat == "R") assessmentRegisterTask.dataView01.items[activeRow].stat = "U";
			});
			
			// KeyDown 이벤트 처리
			assessmentRegisterTask.grid01.onKeyDown.subscribe(function (e, args) {
				if (e.keyCode == 13) {
					// 변경사항 반영
					assessmentRegisterTask.grid01.getEditController().commitCurrentEdit();
					var item = assessmentRegisterTask.dataView01.getItem(args.row);
					
					// 과목 검색 실행
					if (args.cell == 1) assessmentRegisterTask.searchSubject01(item);
				}
			});
			
			// 클릭 이벤트 처리
			assessmentRegisterTask.grid01.onClick.subscribe(function (e, args) {
				// 변경사항 반영
				assessmentRegisterTask.grid01.getEditController().commitCurrentEdit();

				var item = assessmentRegisterTask.dataView01.getItem(args.row);
		    	    	
				// 신규(C) 아니면 return
				if (item.stat != "C") return;

				// 과목검색 버튼
		    	if (args.cell == 6) {
				  	if (e.getNativeEvent().target.classList.contains("btnSearch")) {
				  		// 버튼 클릭인 경우는 전체 검색
				  		assessmentRegisterTask.searchSubject01(item, "all");
				  	}
		    	}
			});
			
			// 신규(C) 아닌 경우 수정불가 컬럼 처리
			assessmentRegisterTask.grid01.onBeforeEditCell.subscribe(function (e, args) {
		    	var item = assessmentRegisterTask.dataView01.getItem(args.row);

		    	if (item.stat != "C") {
		    		if (args.column.field == "gwamokGbNm") return false;		// 과목구분
		    		if (args.column.field == "gijunBiyul") return false;		// 합격기준
		    		if (args.column.field == "panjeongMethod") return false;	// 판정방법
		    		if (args.column.field == "gwamokNm") return false;			// 과목명
		    		if (args.column.field == "gwamokCd") return false;			// 과목코드
		    		if (args.column.field == "btnSearchGwamok") return false;	// 과목찾기버튼
		    	}
			});

			assessmentRegisterTask.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
				var item = assessmentRegisterTask.dataView01.getItem(args.rows[0]);
				(async function() {
					try {
						await assessmentRegisterTask.selectList02(item);
					} catch (error) {
			            warningModal.show("에러", "데이터 조회 실패: " + error);
			            return;
			        }
				})();
			});
		},
		
		searchSubject01 : function(item, all) {
			// 과목 입력값 있으면 과목검색창 조회조건 설정
			if (item.gwamokCd && all != "all") {
				$("#searchSubjectModal").find("#s_name").val(item.gwamokCd);
			}

			// 과목검색 모달 열기
			openModalPopup("searchSubjectModal");
			
			$("#searchSubjectModal").find(".confirm").off("click").on("click", function() {
				if (!searchSubjectModal.setReturnItem()) return;
				
				// 현재 페이지 변수
				var activePage = assessmentRegisterTask.pagination01._currentPage;
				item.gwamokGbNm = searchSubjectModal.returnItem.gwamokGbNm;
				item.gwamokCd = searchSubjectModal.returnItem.gwamokCd;
				item.gwamokNm = searchSubjectModal.returnItem.gwamokNm;
				if (item.stat == "R") item.stat = "U";
				assessmentRegisterTask.dataView01.updateItem(item.id, item);
				
				// 현재 페이지로 이동
				assessmentRegisterTask.pagination01.movePageTo(activePage);
				
				closeModalPopup("searchSubjectModal");
			});
		},
		
		initGrid02 : function() {
			if (assessmentRegisterTask.dataView02) assessmentRegisterTask.dataView02.destroy();
			if (assessmentRegisterTask.grid02) assessmentRegisterTask.grid02.destroy();

			assessmentRegisterTask.columns02 = [
			  	{id: "no"			,name: "No."		,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
			  	{id: "nyeondo"		,name: "연도"			,field: "nyeondo"		,minWidth: 100	,hidden: true},
			  	{id: "gwajeongGb"	,name: "과정구분"		,field: "gwajeongGb"	,minWidth: 100	,hidden: true},
			  	{id: "chasu"		,name: "훈련명"		,field: "chasu"			,minWidth: 100	,hidden: true},
			  	{id: "gwamokCd"		,name: "과목코드"		,field: "gwamokCd"		,minWidth: 60	,hidden: true},
			  	{id: "gwamokNm"		,name: "과목명"		,field: "gwamokNm"		,minWidth: 100	,hidden: true},
			  	{id: "gwajeCd"		,name: "과제코드"		,field: "gwajeCd"		,minWidth: 100	,hidden: true},
			  	{id: "gwajeNo"		,name: "과제번호"		,field: "gwajeNo"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text},
			  	{id: "gwajeNm"		,name: "과제명"		,field: "gwajeNm"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
			  	{id: "baejeom"		,name: "배점"			,field: "baejeom"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "bigo"			,name: "비고"			,field: "bigo"			,minWidth:  60	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
			];

			// instantiate SlickGrid and SlickDataView
			assessmentRegisterTask.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
			assessmentRegisterTask.grid02 = new Slick.Grid("#assessmentRegisterTask-myGrid02", assessmentRegisterTask.dataView02, assessmentRegisterTask.columns02, assessmentRegisterTask.options02);
			assessmentRegisterTask.grid02.setSelectionModel(new Slick.RowSelectionModel());

			assessmentRegisterTask.resizer02 = new Slick.Plugins.Resizer({
			 	container: '#assessmentRegisterTask-myContainer02', // DOM element selector, can be an ID or a class name
			
			     // optionally define some padding and dimensions
			     rightPadding: 0,    // defaults to 0
			     bottomPadding: 30,  // defaults to 20
			     minHeight: 100,     // defaults to 180
			     minWidth: 300,      // defaults to 300
			
			     // you can also add some max values (none by default)
			     // maxHeight: 1000
			     // maxWidth: 2000
			 }
			 // the 2nd argument is an object and is optional
			 // you could pass fixed dimensions, you can pass both height/width or a single dimension (passing both would obviously disable the auto-resize completely)
			 // for example if we pass only the height (as shown below), it will use a fixed height but will auto-resize only the width
			 // { height: 300 }
			);
			assessmentRegisterTask.grid02.registerPlugin(assessmentRegisterTask.resizer02);
			
			// 총 건수 초기화
		    $('#assessmentRegisterTask').find('#rowCnt02').text("총 0 건");	    

			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			assessmentRegisterTask.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
				assessmentRegisterTask.grid02.updateRowCount();
				assessmentRegisterTask.grid02.render();
				
				// 총 건수 표시
				$('#assessmentRegisterTask').find('#rowCnt02').text("총 " + args.itemCount + " 건");
			});
			
			assessmentRegisterTask.dataView02.onRowsChanged.subscribe(function (e, args) {
				assessmentRegisterTask.grid02.invalidateRows(args.rows);
				assessmentRegisterTask.grid02.render();
			});
			
			assessmentRegisterTask.grid02.onSort.subscribe(function (e, args) {
			    sortCol = args.sortCol.field;
			    
			 	// using native sort with comparer
			    assessmentRegisterTask.dataView02.sort(comparer, args.sortAsc);
			});

			assessmentRegisterTask.grid02.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				if (args.item.stat == "R") assessmentRegisterTask.dataView02.items[args.row].stat = "U";
			});
			
			assessmentRegisterTask.grid02.onSelectedRowsChanged.subscribe(function (e, args) {
				var item = assessmentRegisterTask.dataView02.getItem(args.rows[0]);
			});
		},
		
		//---------------------------------------------------
		// 리스트 조회
		//---------------------------------------------------
		selectList01 : function() {
			return new Promise((resolve, reject) => {
				// 훈련차수
				//if ($('#assessmentRegisterTask').find('#s_hunryeonChasu').val() == null || $('#assessmentRegisterTask').find('#s_hunryeonChasu').val() == 0) {
				//	warningModal.show("확인", "훈련차수를 선택하세요.");
				//	return;
				//}
			
				var ajaxOption = {
						url : contextRoot + "/assessment/cadet/standard/registerTask/selectSubjectList.do",
						data : {
							s_year			: $('#assessmentRegisterTask').find("#s_year").val(),
							s_gwajeongGb	: $('#assessmentRegisterTask').find("#s_gwajeongGb").val(),
							s_hunryeonChasu	: $('#assessmentRegisterTask').find("#s_hunryeonChasu").val(),
							s_jungdaeGb		: $('#assessmentRegisterTask').find("#s_jungdaeGb").val(),
							adminYn			: "${LoginUserVO.assessmentAdminYn}",
							userId			: "${LoginUserVO.userId}",
						},
						success : assessmentRegisterTask.selectListCallback01
					};
					ajaxRequest(ajaxOption);
			});
		},
		selectListCallback01 : function(responseData, resultList) {
			// 그리드 초기화
			assessmentRegisterTask.initGrid01();
			
			assessmentRegisterTask.data01 = resultList;
			
			// stat, id, No. 설정
			for (var i = 0; i < assessmentRegisterTask.data01.length; i++){
				assessmentRegisterTask.data01[i].stat 	= "R";
				assessmentRegisterTask.data01[i].id 	= "id_" + i;
				assessmentRegisterTask.data01[i].no 	= i + 1;
				assessmentRegisterTask.data01[i].sort 	= (assessmentRegisterTask.data01[i].sort) ? assessmentRegisterTask.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
				assessmentRegisterTask.data01[i].btnSearchGwamok= "검색";		// 버튼의 텍스트로 사용할 문구 설정
			}
			assessmentRegisterTask.dataView01.beginUpdate();
			assessmentRegisterTask.dataView01.setItems(assessmentRegisterTask.data01);
			assessmentRegisterTask.dataView01.endUpdate();
			
			assessmentRegisterTask.grid01.setFocus();
			assessmentRegisterTask.grid01.invalidate();
			
			// 첫번째 Row 선택
			assessmentRegisterTask.grid01.setActiveCell(0, 0);
		},
		selectList02 : function(item) {
			return new Promise((resolve, reject) => {
				var ajaxOption = {
						url : contextRoot + "/assessment/cadet/standard/registerTask/selectGwajeList.do",
						data : item,
						success : assessmentRegisterTask.selectListCallback02
					};
					ajaxRequest(ajaxOption);
			});
			
		},
		selectListCallback02 : function(responseData, resultList) {
			// 그리드 초기화
			assessmentRegisterTask.initGrid02();
			
			assessmentRegisterTask.data02 = resultList;
			// stat, id, No. 설정
			for (var i = 0; i < assessmentRegisterTask.data02.length; i++){
				assessmentRegisterTask.data02[i].stat 	= "R";
				assessmentRegisterTask.data02[i].id 		= "id_" + i;
				assessmentRegisterTask.data02[i].no 		= i + 1;
				assessmentRegisterTask.data02[i].sort 	= (assessmentRegisterTask.data02[i].sort) ? assessmentRegisterTask.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			}
			assessmentRegisterTask.dataView02.beginUpdate();
			assessmentRegisterTask.dataView02.setItems(assessmentRegisterTask.data02);
			assessmentRegisterTask.dataView02.endUpdate();
			
			assessmentRegisterTask.grid02.setFocus();
			assessmentRegisterTask.grid02.invalidate();
			
			// 첫번째 Row 선택
			assessmentRegisterTask.grid02.setActiveCell(0, 0);
		},
		//---------------------------------------------------
		// Row 추가
		//---------------------------------------------------
		rowAdd02 : function() {
			// 훈련명
			if ($('#assessmentRegisterTask').find('#s_hunryeonChasu').val() == null || $('#assessmentRegisterTask').find('#s_hunryeonChasu').val() === "") {
				warningModal.show("확인", "훈련명을 선택 하십시오.");
				$("#warningModal").find(".confirm").off("click").on("click", function() {
					$('#assessmentRegisterTask').find('#s_hunryeonChasu').focus();
				});
				return;
			}
			// 변경사항 반영
			assessmentRegisterTask.grid01.getEditController().commitCurrentEdit();

			var item = {
				stat			: "C",
				id				: "id_" + (new Date()).getTime(),
				sayongYn		: "Y",
				btnSearchGwamok	: "검색",		// 버튼의 텍스트로 사용할 문구 설정
				nyeondo			: $("#assessmentRegisterTask").find("#s_year").val(),
				gwajeongGb		: $("#assessmentRegisterTask").find("#s_gwajeongGb").val(),
				chasu			: $("#assessmentRegisterTask").find("#s_hunryeonChasu").val(),
				s_jungdaeGb		: $('#assessmentRegisterTask').find("#s_jungdaeGb").val(),
			};
			assessmentRegisterTask.dataView01.beginUpdate();
			assessmentRegisterTask.dataView01.addItem(item);
			assessmentRegisterTask.dataView01.endUpdate();
			
			assessmentRegisterTask.grid01.setFocus();
			assessmentRegisterTask.grid01.invalidate();
			
			// 마지막 페이지로 이동
			assessmentRegisterTask.pagination01.reset(assessmentRegisterTask.dataView01.items.length);
			assessmentRegisterTask.dataView01.setPagingOptions({ pageNum: assessmentRegisterTask.pagination01._getLastPage() - 1 });
			assessmentRegisterTask.pagination01.movePageTo(assessmentRegisterTask.pagination01._getLastPage());
			assessmentRegisterTask.grid01.scrollRowIntoView((assessmentRegisterTask.dataView01.items.length - (assessmentRegisterTask.pagination01._options.itemsPerPage * (assessmentRegisterTask.pagination01._getLastPage() - 1))) - 1);
			assessmentRegisterTask.grid01.setActiveCell((assessmentRegisterTask.dataView01.items.length - (assessmentRegisterTask.pagination01._options.itemsPerPage * (assessmentRegisterTask.pagination01._getLastPage() - 1))) - 1, 1);
		},
		
		//---------------------------------------------------
		// Data 저장
		//---------------------------------------------------
		dataSave02 : function() {
			// 변경사항 반영
			assessmentRegisterTask.grid01.getEditController().commitCurrentEdit();
			var data = [];
			if (!assessmentRegisterTask.checkValid01(data)) return;
			
			if (data.length == 0) {
				warningModal.show("확인", "저장할 데이터가 없습니다.");
				return;
			}

			confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				(async function() {
					try {
	                    var result = await $.ajax({
	                    	url : contextRoot + "/assessment/cadet/standard/registerTask/saveregisterTask.do",
	                        data : {"dataList": JSON.stringify(data)},
	                        type : "post",
	                        dataType : "json"
	                    });
	                    await assessmentRegisterTask.saveCallback01(result);
	                } catch (error) {
	                    console.error("저장 실패:", error);
	                    dangerModal.show("오류", "저장 중 오류가 발생했습니다.");
	                }
				})();
			});
		},
		saveCallback01 : async function(responseData) {
			try {
		        if (responseData.resultCode == "0") {
		            await alertModal.show("확인", responseData.resultMsg);
		            	await assessmentRegisterTask.selectList01();
		        } else {
		            await dangerModal.show("확인", responseData.resultMsg);
		        }
		    } catch (error) {
		    	console.error("저장 실패:", error);
                dangerModal.show("오류", "저장 중 오류가 발생했습니다.");
		    }
		},
		dataSave03 : function() {
			// 변경사항 반영
			assessmentRegisterTask.grid02.getEditController().commitCurrentEdit();
			var data = [];
			if (!assessmentRegisterTask.checkValid02(data)) return;
			
			if (data.length == 0) {
				warningModal.show("확인", "저장할 데이터가 없습니다.");
				return;
			}

			confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				(async function() {
					try {
	                    var result = await $.ajax({
	                    	url : contextRoot + "/assessment/cadet/standard/registerTask/saveGwaje.do",
	                        data : {"dataList": JSON.stringify(data)},
	                        type : "post",
	                        dataType : "json"
	                    });
	                    await assessmentRegisterTask.saveCallback02(result);
	                } catch (error) {
	                    console.error("저장 실패:", error);
	                    dangerModal.show("오류", "저장 중 오류가 발생했습니다.");
	                }
				})();
			});
		},
		saveCallback02 : async function(responseData) {
			var activeRow01 = assessmentRegisterTask.grid01.activeRow;
			try {
		        if (responseData.resultCode == "0") {
		            await alertModal.show("확인", responseData.resultMsg);
	            	await assessmentRegisterTask.selectList02(assessmentRegisterTask.grid01.data.items[activeRow01]);
		        } else {
		            await dangerModal.show("확인", responseData.resultMsg);
		        }
		    } catch (error) {
		    	console.error("저장 실패:", error);
                dangerModal.show("오류", "저장 중 오류가 발생했습니다.");
		    }
		},
		
		//---------------------------------------------------
		// 데이터 유효성 체크
		//---------------------------------------------------
		checkValid01 : function(data) {
			var items = assessmentRegisterTask.grid01.data.items;
			for (var i = 0; i < items.length; i++) {
				assessmentRegisterTask.grid01.scrollRowIntoView((items.length - (assessmentRegisterTask.pagination01._options.itemsPerPage * (assessmentRegisterTask.pagination01._getLastPage() - 1))) - 1);
				assessmentRegisterTask.grid01.setActiveCell((assessmentRegisterTask.dataView01.items.length - (assessmentRegisterTask.pagination01._options.itemsPerPage * (assessmentRegisterTask.pagination01._getLastPage() - 1))) - 1, 1);

				var activePage = parseInt(i / assessmentRegisterTask.pagination01._options.itemsPerPage) + 1;
				var activeRow = i % assessmentRegisterTask.pagination01._options.itemsPerPage;
				
				if (items[i].stat == "C" || items[i].stat == "U") {
					assessmentRegisterTask.pagination01.movePageTo(activePage);
					
					// 과목명
					if (items[i].gwamokNm == null || items[i].gwamokNm === "") {
						warningModal.show("확인", "과목을 입력하세요.");
						assessmentRegisterTask.grid01.scrollRowIntoView(activeRow);
						assessmentRegisterTask.grid01.setActiveCell(activeRow, 1);
						return false;
					}
					// 입력한 과목코드가 리스트에 존재하는지 확인
					var count = items.reduce(function(acc, curr) {
					    if (curr["nyeondo"] === items[i].nyeondo &&
					        curr["gwajeongGb"] === items[i].gwajeongGb &&
					        curr["chasu"] === items[i].chasu &&
					        curr["gwamokCd"] === items[i].gwamokCd) {
					        return (acc + 1);
					    }
					    return acc;
					}, 0);
					if (count > 1) {
						warningModal.show("확인", "이미 사용중인 과목코드입니다.");
						$("#warningModal").find(".confirm").off("click").on("click", function() {
							assessmentRegisterTask.grid01.scrollRowIntoView(i);
							assessmentRegisterTask.grid01.setActiveCell(i, 4);
						});
						return false;
					}
					// 판성방법
					if (!items[i].panjeongMethod || items[i].panjeongMethod.trim() === "") {
						warningModal.show("확인", "성적 판정방법을 선택하세요.");
						assessmentRegisterTask.grid01.scrollRowIntoView(activeRow);
						assessmentRegisterTask.grid01.setActiveCell(activeRow, 2);
						return false;
					}
					// 판성방법
					if (items[i].panjeongMethod === '01') {
						if (items[i].gijunBiyul <= 0) {
							warningModal.show("확인", "합격 기준비율을 입력하세요.");
							assessmentRegisterTask.grid01.scrollRowIntoView(activeRow);
							assessmentRegisterTask.grid01.setActiveCell(activeRow, 3);
							return false;
						}
						
						if (items[i].gijunBiyul > 100) {
							warningModal.show("확인", "합격 기준비율은 100%를 초과할 수 없습니다.");
							assessmentRegisterTask.grid01.scrollRowIntoView(activeRow);
							assessmentRegisterTask.grid01.setActiveCell(activeRow, 4);
							return false;
						}
					}
					
					
					data.push(items[i]);
				}
			}
			
			return true;
		},
		checkValid02 : function(data) {
			var items = assessmentRegisterTask.grid02.data.items;
			for (var i = 0; i < items.length; i++) {
				assessmentRegisterTask.grid02.scrollRowIntoView(items.length - 1);
				assessmentRegisterTask.grid02.setActiveCell(items.length - 1, 0);
				
				if (items[i].stat == "C" || items[i].stat == "U") {
					
					// 과제번호
					if (items[i].gwajeNo == null || items[i].gwajeNo === "") {
						warningModal.show("확인", "과제번호를 입력하세요.");
						assessmentRegisterTask.grid02.scrollRowIntoView(i);
						assessmentRegisterTask.grid02.setActiveCell(i, 1);
						return false;
					}
					// 과제명
					if (items[i].gwajeNm == null || items[i].gwajeNm === "") {
						warningModal.show("확인", "과제명을 입력하세요.");
						assessmentRegisterTask.grid02.scrollRowIntoView(i);
						assessmentRegisterTask.grid02.setActiveCell(i, 2);
						return false;
					}
					// 입력한 과목코드가 리스트에 존재하는지 확인
					var count = items.reduce(function(acc, curr) {
					    if (curr["nyeondo"] === items[i].nyeondo &&
					        curr["gwajeongGb"] === items[i].gwajeongGb &&
					        curr["chasu"] === items[i].chasu &&
					        curr["gwamokCd"] === items[i].gwamokCd &&
					    	curr["gwajeNo"] === items[i].gwajeNo) {
					        return (acc + 1);
					    }
					    return acc;
					}, 0);
					if (count > 1) {
						warningModal.show("확인", "이미 사용중인 과제번호입니다.");
						$("#warningModal").find(".confirm").off("click").on("click", function() {
							assessmentRegisterTask.grid02.scrollRowIntoView(i);
							assessmentRegisterTask.grid02.setActiveCell(i, 5);
						});
						return false;
					}
					
					data.push(items[i]);
				}
			}
			
			return true;
		},
		
		//---------------------------------------------------
		// Row 삭제
		//---------------------------------------------------
		rowDelete02 : function() {
			if (assessmentRegisterTask.grid01.data.items.length == 0) {
				warningModal.show("확인", "삭제할 데이터가 없습니다.");
			} else if (assessmentRegisterTask.grid01.activeRow === undefined || assessmentRegisterTask.grid01.activeRow === null) {
				warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
			} else {
				// 변경사항 반영
				assessmentRegisterTask.grid01.getEditController().commitCurrentEdit();
				
				var activePage = assessmentRegisterTask.pagination01.getCurrentPage();
				var activeRow = assessmentRegisterTask.grid01.activeRow + (assessmentRegisterTask.pagination01._options.itemsPerPage * (assessmentRegisterTask.pagination01.getCurrentPage() - 1));
				
				// 신규  Row이면 바로 삭제
				if (assessmentRegisterTask.grid01.data.items[activeRow].stat == "C") {
					assessmentRegisterTask.dataView01.deleteItem(assessmentRegisterTask.grid01.data.items[activeRow].id);
					assessmentRegisterTask.grid01.invalidate();
					assessmentRegisterTask.pagination01.reset(assessmentRegisterTask.grid01.data.items.length);
					assessmentRegisterTask.pagination01.movePageTo(activePage);
					return;
				}
				
				// 사용중 코드 확인
				if (assessmentRegisterTask.grid01.data.items[activeRow].sayongYn == "Y") {
					warningModal.show("확인", "사용중인 훈련코드는 삭제할 수 없습니다.");
					return;
				}
				
				confirmModal.show("삭제확인", "[" + assessmentRegisterTask.grid01.data.items[activeRow].gwamokNm + "] 삭제 하시겠습니까?");
				$("#confirmModal").find(".confirm").off("click").on("click", function() {
					var ajaxOption = {
						url : contextRoot + "/assessment/cadet/standard/registerTask/deleteRegisterTask.do",
						data : assessmentRegisterTask.grid01.data.items[activeRow],
						success : assessmentRegisterTask.deleteCallback01
					};
					ajaxRequest(ajaxOption);
				});
			}
		},
		deleteCallback01 : function(responseData) {
			if (responseData.resultCode == "0") {
				alertModal.show("확인", responseData.resultMsg);
				// 삭제 성공이므로 재조회
				assessmentRegisterTask.selectList01();
			} else {
				dangerModal.show("확인", responseData.resultMsg);
			}
		},
		
		//---------------------------------------------------
		// 행 추가
		//---------------------------------------------------
		rowAdd03 : function() {
			// 그리드01 현재 Row
			var activeRow01 = assessmentRegisterTask.grid01.activeRow;
			var item = {
					stat			: "C",
					id				: "id_" + (new Date()).getTime(),
					nyeondo			: assessmentRegisterTask.grid01.data.items[activeRow01].nyeondo,		// 연도
					gwajeongGb		: assessmentRegisterTask.grid01.data.items[activeRow01].gwajeongGb,	// 과정구분
					chasu			: assessmentRegisterTask.grid01.data.items[activeRow01].chasu,			// 차수
					gwamokCd		: assessmentRegisterTask.grid01.data.items[activeRow01].gwamokCd,		// 과목코드
					jungdaeCd		: assessmentRegisterTask.grid01.data.items[activeRow01].jungdaeCd,
					gwajeCd			: "자동생성"																	// 과제코드
					};
			assessmentRegisterTask.dataView02.beginUpdate();
			assessmentRegisterTask.dataView02.addItem(item);
			assessmentRegisterTask.dataView02.endUpdate();

			assessmentRegisterTask.grid02.setFocus();
			assessmentRegisterTask.grid02.invalidate();
			
			// 마지막 Row로 이동
			assessmentRegisterTask.grid02.scrollRowIntoView(assessmentRegisterTask.dataView02.items.length - 1);
			assessmentRegisterTask.grid02.setActiveCell(assessmentRegisterTask.dataView02.items.length - 1, 2);
		},
		
		//---------------------------------------------------
		// 행 삭제
		//---------------------------------------------------
		rowDelete03 : function() {
			if (assessmentRegisterTask.grid02.data.items.length == 0) {
				warningModal.show("확인", "삭제할 데이터가 없습니다.");
			} else if (assessmentRegisterTask.grid02.activeRow === undefined || assessmentRegisterTask.grid02.activeRow === null) {
				warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
			} else {
				// 변경사항 반영
				assessmentRegisterTask.grid02.getEditController().commitCurrentEdit();
				
				var activeRow = assessmentRegisterTask.grid02.activeRow;
				
				// 신규  Row이면 바로 삭제
				if (assessmentRegisterTask.grid02.data.items[activeRow].stat == "C") {
					assessmentRegisterTask.dataView02.deleteItem(assessmentRegisterTask.grid02.data.items[activeRow].id);
					assessmentRegisterTask.grid02.invalidate();
					return;
				}
				
				confirmModal.show("삭제확인", "[" + assessmentRegisterTask.grid02.data.items[activeRow].gwajeNm + "] 삭제 하시겠습니까?");
				$("#confirmModal").find(".confirm").off("click").on("click", function() {
					var ajaxOption = {
						url : contextRoot + "/assessment/cadet/standard/registerTask/deleteGwaje.do",
						data : assessmentRegisterTask.grid02.data.items[activeRow],
						success : assessmentRegisterTask.deleteCallback02
					};
					ajaxRequest(ajaxOption);
				});
			}
		},
		deleteCallback02 : function(responseData) {
			// 그리드01 현재 Row
			var activeRow01 = assessmentRegisterTask.grid01.activeRow;

			if (responseData.resultCode == "0") {
				alertModal.show("확인", responseData.resultMsg);
				// 삭제 성공이므로 재조회
				assessmentRegisterTask.selectList02(assessmentRegisterTask.grid02.data.items[activeRow01]);
			} else {
				dangerModal.show("확인", responseData.resultMsg);
			}
		},
		
		//---------------------------------------------------
		// 복사
		//---------------------------------------------------
		copy01: function () {
		    // 모달 열면서 값 세팅
		    console.log("s_year : ",$("#assessmentRegisterTask").find("#s_year").val());
			    copyRegisterTaskModal.setParamItem({
			        g_year: $("#assessmentRegisterTask").find("#s_year").val(),
			        g_gwajeongGb: $("#assessmentRegisterTask").find("#s_gwajeongGb").val(),
			        g_hunryeonChasu: $("#assessmentRegisterTask").find("#s_hunryeonChasu").val(),
			        g_hunryeonGb: $("#assessmentRegisterTask").find("#s_hunryeonGb").val(),
			        g_jungdaeGb: $("#assessmentRegisterTask").find("#s_jungdaeGb").val(),
			        
			    });
		    openModalPopup("copyRegisterTaskModal");
		    
		},
		
		//---------------------------------------------------
		// Excel 저장
		//---------------------------------------------------
		excel01 : function() {
			if (assessmentRegisterTask.grid02.data.items.length == 0) {
				warningModal.show("확인", "저장할 데이터가 없습니다.");
			} else {
							
				exportExcelForGrid("평가과목별 과제목록", assessmentRegisterTask.grid02.getColumns(), assessmentRegisterTask.dataView02.getItems(), assessmentRegisterTask.menuInfo);
			
			}
		},
};

</script>