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

<div class="page-content" id="commissionedSubjectMng" style="padding: 0.25rem 3px 3px 3px">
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
				</div>
			</div>
		</div>
	</div>
	
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row align-items-center mb-2">
				<div class="col-sm-6 d-flex">
					<div class="font-14"><i class="bx bx-list-ul"></i></div>
					<div class="ms-1">평가과목</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd02"><i class="bx bx-book-add"></i>신규</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave02"><i class="bx bx-save"></i>저장</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete02"><i class="bx bx-eraser"></i>삭제</button>	
				</div>
				<div class="col-sm-1 text-end" id="rowCnt01">총 0 건</div>
			</div>
	
			<div class="row align-items-center">
				<div class="col-sm-12 d-flex" id="commissionedSubjectMng-myContainer01">
					<div id="commissionedSubjectMng-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="commissionedSubjectMng-pagination01" class="tui-pagination"></div>
			</div>
		</div>
	</div>
</div>

<script>
$(document).ready(function() {
	//---------------------------------------------------
	// 메뉴정보 설정
	//---------------------------------------------------
	commissionedSubjectMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------


	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 과정구분
	$('#commissionedSubjectMng').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#commissionedSubjectMng').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'gisu'
		        ,s_year      : $('#commissionedSubjectMng').find("#s_year").val()
		        ,s_gwajeongGb: $('#commissionedSubjectMng').find("#s_gwajeongGb").val()
		        ,optionLabel : "기수 선택"
			});
   		}
	});
	
	// 훈련구분
    $('#commissionedSubjectMng').find('#s_hunryeonGb').setCommonCodeList({
	     daeCd       : 'EE020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "교육대 선택"
    	,callbackFunc : function() {
	    	// 중대 조회
		    $('#commissionedSubjectMng').find('#s_jungdaeGb').setCommonCodeList({
		    	daeCd       : 'EE160'
	    	    ,sayongYn	 : 'Y'
    	    	,item01      : $('#commissionedSubjectMng').find("#s_hunryeonGb").val()
	    	    ,optionLabel : "중대 선택"
			});
   		}
	});

	//---------------------------------------------------
	// Form select 설정
	//---------------------------------------------------
	// 입력방법
   
	
	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	commissionedSubjectMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 연도 변경
	$('#commissionedSubjectMng').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#commissionedSubjectMng').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#commissionedSubjectMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#commissionedSubjectMng').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 과정구분 변경
	$('#commissionedSubjectMng').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#commissionedSubjectMng').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#commissionedSubjectMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#commissionedSubjectMng').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 교육대 변경
	$('#commissionedSubjectMng').find("#s_hunryeonGb").on("change", function(e) {
		// 중대 select 설정
	    $('#commissionedSubjectMng').find('#s_jungdaeGb').setCommonCodeList({
	    	daeCd       : 'EE160'
    	    ,sayongYn	 : 'Y'
   	    	,item01      : $('#commissionedSubjectMng').find("#s_hunryeonGb").val()
    	    ,optionLabel : "중대 선택"
		});
	});

	// 조회
	$('#commissionedSubjectMng').find("#btnSelect01").on("click", function() {
		(async function() {
			try {
				await commissionedSubjectMng.selectList01();
			} catch (error) {
	            warningModal.show("에러", "데이터 조회 실패: " + error);
	            return;
	        }
		})();
	});
	// 신규
	$('#commissionedSubjectMng').find("#btnAdd02").on("click", function() {
		commissionedSubjectMng.rowAdd02();
	});
	// 저장
	$('#commissionedSubjectMng').find("#btnSave02").on("click", function() {
		commissionedSubjectMng.dataSave02();
	});
	// 삭제
	$('#commissionedSubjectMng').find("#btnDelete02").on("click", function() {
		commissionedSubjectMng.rowDelete02();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
});

var commissionedSubjectMng = {
		menuInfo : null,
		resizer01 : null,
		grid01 : null,
		dataView01 : null,
		data01 : {},
		columns01 : [],
		options01 : {
			editable: true,
			enableAddRow: false,
			enableCellNavigation: true,
			enableColumnReorder: false,
			forceFitColumns: true,
			rowHeight: 30,
			headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		},
		
		initGridAll : function() {
			commissionedSubjectMng.initGrid01();
		},
		
		initGrid01 : function() {
			if (commissionedSubjectMng.dataView01) commissionedSubjectMng.dataView01.destroy();
			if (commissionedSubjectMng.grid01) commissionedSubjectMng.grid01.destroy();
			
			commissionedSubjectMng.columns01 = [
			  	{id: "no"				,name: "No."	,field: "no"				,maxWidth: 40	,cssClass: "text-center",resizable: false	,sortable: false},
			  	{id: "pgHangmokCd"		,name: "*과목코드"	,field: "pgHangmokCd"		,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "btnSearchGwamok"	,name: "검색"		,field: "btnSearchGwamok"	,minWidth: 40	,cssClass: ""			,resizable: true	,sortable: false									,formatter: Slick.Formatters.ButtonSearch},
			  	{id: "pgHangmokNm"		,name: "과목명"	,field: "pgHangmokNm"		,minWidth: 80	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "gibonYn"			,name: "기본과목"	,field: "gibonYn"			,minWidth: 80	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
			  	{id: "bigo"				,name: "비고"		,field: "bigo"				,minWidth:  200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
			];
			
			// instantiate SlickGrid and SlickDataView
			commissionedSubjectMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
			commissionedSubjectMng.grid01 = new Slick.Grid("#commissionedSubjectMng-myGrid01", commissionedSubjectMng.dataView01, commissionedSubjectMng.columns01, commissionedSubjectMng.options01);
			commissionedSubjectMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

			commissionedSubjectMng.resizer01 = new Slick.Plugins.Resizer({
		    	container: '#commissionedSubjectMng-myContainer01', // DOM element selector, can be an ID or a class name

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
			commissionedSubjectMng.grid01.registerPlugin(commissionedSubjectMng.resizer01);
		    
		    // 페이징 처리
		    commissionedSubjectMng.pagination01 = new tui.Pagination('#commissionedSubjectMng-pagination01', {
		        totalItems: 0,
		        itemsPerPage: 20,
		        visiblePages: 10
		    });
		    commissionedSubjectMng.dataView01.setPagingOptions({ pageSize: 20 });
		    commissionedSubjectMng.pagination01.on('beforeMove', function(eventData) {
				// 변경사항 반영
				commissionedSubjectMng.grid01.getEditController().commitCurrentEdit();
				commissionedSubjectMng.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
		    });
		    
		 	// 총 건수 초기화
		    $('#commissionedSubjectMng').find('#rowCnt01').text("총 0 건");
		    
		    // 헤더 grouping 함수 있는 경우 실행
		    //if (commissionedSubjectMng.createHeaderRow01) commissionedSubjectMng.createHeaderRow01();
		    
			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			commissionedSubjectMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
				commissionedSubjectMng.grid01.updateRowCount();
				commissionedSubjectMng.grid01.render();
				
				// 총 건수 표시
				$('#commissionedSubjectMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
				commissionedSubjectMng.pagination01.reset(args.itemCount);
			});
			
			commissionedSubjectMng.dataView01.onRowsChanged.subscribe(function (e, args) {
				commissionedSubjectMng.grid01.invalidateRows(args.rows);
				commissionedSubjectMng.grid01.render();
			});
			
			commissionedSubjectMng.grid01.onSort.subscribe(function (e, args) {
			    sortCol = args.sortCol.field;
			    
			 	// using native sort with comparer
			    commissionedSubjectMng.dataView01.sort(comparer, args.sortAsc);
			 	// 첫 페이지로 이동
				commissionedSubjectMng.pagination01.movePageTo(1);
			});
			
			commissionedSubjectMng.grid01.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				var activePage = commissionedSubjectMng.pagination01.getCurrentPage();
				var activeRow = commissionedSubjectMng.grid01.activeRow + (commissionedSubjectMng.pagination01._options.itemsPerPage * (commissionedSubjectMng.pagination01.getCurrentPage() - 1));
				if (args.item.stat == "R") commissionedSubjectMng.dataView01.items[args.row].stat = "U";
			});
			
			// KeyDown 이벤트 처리
			commissionedSubjectMng.grid01.onKeyDown.subscribe(function (e, args) {
				if (e.keyCode == 13) {
					// 변경사항 반영
					commissionedSubjectMng.grid01.getEditController().commitCurrentEdit();
					var item = commissionedSubjectMng.dataView01.getItem(args.row);
					
					// 과목 검색 실행
					if (args.cell == 1) commissionedSubjectMng.searchSubject01(item);
				}
			});
			
			// 클릭 이벤트 처리
			commissionedSubjectMng.grid01.onClick.subscribe(function (e, args) {
				// 변경사항 반영
				commissionedSubjectMng.grid01.getEditController().commitCurrentEdit();

				var item = commissionedSubjectMng.dataView01.getItem(args.row);
		    	    	
				// 신규(C) 아니면 return
				if (item.stat != "C") return;

				// 과목검색 버튼
		    	if (args.cell == 2) {
				  	if (e.getNativeEvent().target.classList.contains("btnSearch")) {
				  		// 버튼 클릭인 경우는 전체 검색
				  		commissionedSubjectMng.searchSubject01(item, "all");
				  	}
		    	}
			});
			
			commissionedSubjectMng.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
				var item = commissionedSubjectMng.dataView01.getItem(args.rows[0]);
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
				var activePage = commissionedSubjectMng.pagination01._currentPage;
				item.pgHangmokCd = searchSubjectModal.returnItem.gwamokCd;
				item.pgHangmokNm = searchSubjectModal.returnItem.gwamokNm;
				if (item.stat == "R") item.stat = "U";
				commissionedSubjectMng.dataView01.updateItem(item.id, item);
				
				// 현재 페이지로 이동
				commissionedSubjectMng.pagination01.movePageTo(activePage);
				
				closeModalPopup("searchSubjectModal");
			});
		},
		
		//---------------------------------------------------
		// 리스트 조회
		//---------------------------------------------------
		selectList01 : function() {
			return new Promise((resolve, reject) => {
				// 임평차수
				if ($('#commissionedSubjectMng').find('#s_chasu').val() == null || $('#commissionedSubjectMng').find('#s_chasu').val() === "") {
					warningModal.show("확인", "임평차수를 선택 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						$('#commissionedSubjectMng').find('#s_chasu').focus();
					});
					return;
				}
			
				var ajaxOption = {
						url : contextRoot + "/commissioned/commissioned/comprehensive/subjectMng/selectIpGwamokList.do",
						data : {
							s_year			: $('#commissionedSubjectMng').find("#s_year").val(),
							s_gwajeongGb	: $('#commissionedSubjectMng').find("#s_gwajeongGb").val(),
							s_hunryeonChasu	: $('#commissionedSubjectMng').find("#s_hunryeonChasu").val(),
							s_jungdaeGb		: $('#commissionedSubjectMng').find("#s_jungdaeGb").val(),
							adminYn			: "${LoginUserVO.assessmentAdminYn}",
							userId			: "${LoginUserVO.userId}",
						},
						success : commissionedSubjectMng.selectListCallback01
					};
					ajaxRequest(ajaxOption);
			});
		},
		selectListCallback01 : function(responseData, resultList) {
			// 그리드 초기화
			commissionedSubjectMng.initGrid01();
			
			commissionedSubjectMng.data01 = resultList;
			
			// stat, id, No. 설정
			for (var i = 0; i < commissionedSubjectMng.data01.length; i++){
				commissionedSubjectMng.data01[i].stat 	= "R";
				commissionedSubjectMng.data01[i].id 	= "id_" + i;
				commissionedSubjectMng.data01[i].no 	= i + 1;
				commissionedSubjectMng.data01[i].sort 	= (commissionedSubjectMng.data01[i].sort) ? commissionedSubjectMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
				commissionedSubjectMng.data01[i].btnSearchGwamok= "검색";		// 버튼의 텍스트로 사용할 문구 설정
			}
			commissionedSubjectMng.dataView01.beginUpdate();
			commissionedSubjectMng.dataView01.setItems(commissionedSubjectMng.data01);
			commissionedSubjectMng.dataView01.endUpdate();
			
			commissionedSubjectMng.grid01.setFocus();
			commissionedSubjectMng.grid01.invalidate();
			
			// 첫번째 Row 선택
			commissionedSubjectMng.grid01.setActiveCell(0, 0);
		},
		
		//---------------------------------------------------
		// Row 추가
		//---------------------------------------------------
		rowAdd02 : function() {
			// 임평차수
			if ($('#commissionedSubjectMng').find('#s_chasu').val() == null || $('#commissionedSubjectMng').find('#s_chasu').val() === "") {
				warningModal.show("확인", "임평차수를 선택 하십시오.");
				$("#warningModal").find(".confirm").off("click").on("click", function() {
					$('#commissionedSubjectMng').find('#s_chasu').focus();
				});
				return;
			}
			// 변경사항 반영
			commissionedSubjectMng.grid01.getEditController().commitCurrentEdit();

			var item = {
				stat			: "C",
				id				: "id_" + (new Date()).getTime(),
				btnSearchGwamok	: "검색",		// 버튼의 텍스트로 사용할 문구 설정
				nyeondo		: $('#commissionedSubjectMng').find("#s_year").val(),
				gwajeongGb	: $('#commissionedSubjectMng').find("#s_gwajeongGb").val(), 
				chasu		: $("#commissionedSubjectMng").find("#s_hunryeonChasu").val(),
				jungdaeCd	: $('#commissionedSubjectMng').find("#s_jungdaeGb").val(),
			};
			commissionedSubjectMng.dataView01.beginUpdate();
			commissionedSubjectMng.dataView01.addItem(item);
			commissionedSubjectMng.dataView01.endUpdate();
			
			commissionedSubjectMng.grid01.setFocus();
			commissionedSubjectMng.grid01.invalidate();
			
			// 마지막 페이지로 이동
			commissionedSubjectMng.pagination01.reset(commissionedSubjectMng.dataView01.items.length);
			commissionedSubjectMng.dataView01.setPagingOptions({ pageNum: commissionedSubjectMng.pagination01._getLastPage() - 1 });
			commissionedSubjectMng.pagination01.movePageTo(commissionedSubjectMng.pagination01._getLastPage());
			commissionedSubjectMng.grid01.scrollRowIntoView((commissionedSubjectMng.dataView01.items.length - (commissionedSubjectMng.pagination01._options.itemsPerPage * (commissionedSubjectMng.pagination01._getLastPage() - 1))) - 1);
			commissionedSubjectMng.grid01.setActiveCell((commissionedSubjectMng.dataView01.items.length - (commissionedSubjectMng.pagination01._options.itemsPerPage * (commissionedSubjectMng.pagination01._getLastPage() - 1))) - 1, 1);
		},
		
		//---------------------------------------------------
		// Data 저장
		//---------------------------------------------------
		dataSave02 : function() {
			// 변경사항 반영
			commissionedSubjectMng.grid01.getEditController().commitCurrentEdit();
			var data = [];
			if (!commissionedSubjectMng.checkValid01(data)) return;
			
			if (data.length == 0) {
				warningModal.show("확인", "저장할 데이터가 없습니다.");
				return;
			}

			confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				(async function() {
					try {
	                    var result = await $.ajax({
	                    	url : contextRoot + "/commissioned/commissioned/comprehensive/subjectMng/saveSubjectMng.do",
	                        data : {"dataList": JSON.stringify(data)},
	                        type : "post",
	                        dataType : "json"
	                    });
	                    await commissionedSubjectMng.saveCallback01(result);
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
	            	await commissionedSubjectMng.selectList01();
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
			var items = commissionedSubjectMng.grid01.data.items;
			for (var i = 0; i < items.length; i++) {
				commissionedSubjectMng.grid01.scrollRowIntoView((items.length - (commissionedSubjectMng.pagination01._options.itemsPerPage * (commissionedSubjectMng.pagination01._getLastPage() - 1))) - 1);
				commissionedSubjectMng.grid01.setActiveCell((commissionedSubjectMng.dataView01.items.length - (commissionedSubjectMng.pagination01._options.itemsPerPage * (commissionedSubjectMng.pagination01._getLastPage() - 1))) - 1, 1);

				var activePage = parseInt(i / commissionedSubjectMng.pagination01._options.itemsPerPage) + 1;
				var activeRow = i % commissionedSubjectMng.pagination01._options.itemsPerPage;
				
				if (items[i].stat == "C" || items[i].stat == "U") {
					commissionedSubjectMng.pagination01.movePageTo(activePage);
					
					// 과목명
					if (items[i].pgHangmokNm == null || items[i].pgHangmokNm === "") {
						warningModal.show("확인", "과목을 입력하세요.");
						commissionedSubjectMng.grid01.scrollRowIntoView(activeRow);
						commissionedSubjectMng.grid01.setActiveCell(activeRow, 1);
						return false;
					}
					// 입력한 과목코드가 리스트에 존재하는지 확인
					var count = items.reduce(function(acc, curr) {
					    if (curr["nyeondo"] === items[i].nyeondo &&
					        curr["gwajeongGb"] === items[i].gwajeongGb &&
					        curr["chasu"] === items[i].chasu &&
					        curr["gwamokCd"] === items[i].pgHangmokCd) {
					        return (acc + 1);
					    }
					    return acc;
					}, 0);
					if (count > 1) {
						warningModal.show("확인", "이미 사용중인 과목코드입니다.");
						$("#warningModal").find(".confirm").off("click").on("click", function() {
							commissionedSubjectMng.grid01.scrollRowIntoView(i);
							commissionedSubjectMng.grid01.setActiveCell(i, 1);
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
		rowDelete02 : async function() {
			if (commissionedSubjectMng.grid01.data.items.length == 0) {
				warningModal.show("확인", "삭제할 데이터가 없습니다.");
			} else if (commissionedSubjectMng.grid01.activeRow === undefined || commissionedSubjectMng.grid01.activeRow === null) {
				warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
			} else {
				// 변경사항 반영
				commissionedSubjectMng.grid01.getEditController().commitCurrentEdit();
				
				var activePage = commissionedSubjectMng.pagination01.getCurrentPage();
				var activeRow = commissionedSubjectMng.grid01.activeRow + (commissionedSubjectMng.pagination01._options.itemsPerPage * (commissionedSubjectMng.pagination01.getCurrentPage() - 1));
				
				// 신규  Row이면 바로 삭제
				if (commissionedSubjectMng.grid01.data.items[activeRow].stat == "C") {
					commissionedSubjectMng.dataView01.deleteItem(commissionedSubjectMng.grid01.data.items[activeRow].id);
					commissionedSubjectMng.grid01.invalidate();
					commissionedSubjectMng.pagination01.reset(commissionedSubjectMng.grid01.data.items.length);
					commissionedSubjectMng.pagination01.movePageTo(activePage);
					return;
				}
				
				try {
			        var result = await $.ajax({
			            url : contextRoot + "/commissioned/commissioned/comprehensive/subjectMng/checkSubjectMng.do",
			            data : commissionedSubjectMng.grid01.data.items[activeRow],
			            type : "post",
			            dataType : "json"
			        });

			        await commissionedSubjectMng.deleteCallback01(result);
			    } catch (error) {
			        console.error("임관종합평가 삭제 실패:", error);
			        dangerModal.show("오류", "임관종합평가 삭제 중 오류가 발생했습니다.");
			    }
			}
		},
		deleteCallback01 : function(responseData) {
			var activeRow01 = commissionedSubjectMng.grid01.activeRow;

		    if (responseData.resultCode == "1") {
		        confirmModal.show("확인", responseData.resultMsg);
		        $("#confirmModal").find(".confirm").off("click").on("click", function(e) {
		            e.currentTarget.blur();

		            (async function() {
		                try {
		                    var result = await $.ajax({
		                        url : contextRoot + "/commissioned/commissioned/comprehensive/subjectMng/deleteSubjectMng.do",
		                        data : commissionedSubjectMng.grid01.data.items[activeRow01],
		                        type : "post",
		                        dataType : "json"
		                    });
		                    await commissionedSubjectMng.deleteCallback02(result);
		                } catch (error) {
		                	console.error("임관종합평가 삭제 실패:", error);
		    		        dangerModal.show("오류", "임관종합평가 삭제 중 오류가 발생했습니다.");
		                }
		            })(); // 즉시실행 async 함수로 감싸줌
		        });
		    } else {
		        dangerModal.show("확인", responseData.resultMsg);
		    }
		},
		deleteCallback02 : async function(responseData) {
			try {
		        if (responseData.resultCode == "0") {
		            await alertModal.show("확인", responseData.resultMsg);
	            	await commissionedSubjectMng.selectList01();
		        } else {
		            await dangerModal.show("확인", responseData.resultMsg);
		        }
		    } catch (error) {
		    	console.error("임관종합평가 삭제 실패:", error);
		        dangerModal.show("오류", "임관종합평가 삭제 중 오류가 발생했습니다.");
		    }
		},
}
</script>