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

<div class="page-content" id="educationTypeCodeMng" style="padding: 0.25rem 3px 3px 3px">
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
				<div class="col-sm-auto">
					<input type="text" class="form-control form-control-sm" placeholder="탄종명 입력..." name="s_name" id="s_name" title="탄종명 입력" />
				</div>
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnExcel01"><i class="bx bx-spreadsheet"></i>엑셀</button>
				</div>
			</div>
		</div>
	</div>
	
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row align-items-center mb-2">
				<div class="col-sm-6 d-flex">
					<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
					<div class="ms-1">탄종 코드관리 (탄종코드 신규생성시 숫자 및 영문대문자로만 구성)</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-book-add"></i>신규</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i class="bx bx-save"></i>저장</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>									
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="educationTypeCodeMng-myContainer01">
					<div id="educationTypeCodeMng-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="educationTypeCodeMng-pagination01" class="tui-pagination"></div>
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
	//---------------------------------------------------
	// 메뉴정보 설정
	//---------------------------------------------------
	educationTypeCodeMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	educationTypeCodeMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#educationTypeCodeMng").find("#btnSelect01").on("click", function() {
		educationTypeCodeMng.selectList01();
	});
	// 엑셀
	$("#educationTypeCodeMng").find("#btnExcel01").on("click", function() {
		educationTypeCodeMng.excel01();
	});
	// 신규
	$("#educationTypeCodeMng").find("#btnAdd01").on("click", function() {
		educationTypeCodeMng.rowAdd01();
	});
	// 저장
	$("#educationTypeCodeMng").find("#btnSave01").on("click", function() {
		educationTypeCodeMng.dataSave01();
	});
	// 삭제
	$("#educationTypeCodeMng").find("#btnDelete01").on("click", function() {
		educationTypeCodeMng.rowDelete01();
	});
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	educationTypeCodeMng.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var educationTypeCodeMng = {
	//---------------------------------------------------
	// 페이지 변수
	//---------------------------------------------------
	menuInfo : null,
	resizer01 : null,
	pagination01 : null,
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
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		educationTypeCodeMng.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (educationTypeCodeMng.dataView01) educationTypeCodeMng.dataView01.destroy();
		if (educationTypeCodeMng.grid01) educationTypeCodeMng.grid01.destroy();

		educationTypeCodeMng.columns01 = [
		  	{id: "no"				,name: "No."	,field: "no"			,minWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "dodicCd"			,name: "*탄종코드"	,field: "dodicCd"		,minWidth:  80	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text		,inputFormat: "only-engnumUpper"},
		  	{id: "sayongHwagi"		,name: "적용화기"	,field: "sayongHwagi"	,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "tanjongNm"		,name: "*탄종명"	,field: "tanjongNm"		,minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "sikbyeolBuho"		,name: "식별부호"	,field: "sikbyeolBuho"	,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "jeongmildo"		,name: "정밀도"	,field: "jeongmildo"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Float	,inputFormat: "num-dot"},
		  	{id: "tanjaJikgyeong"	,name: "탄자직경"	,field: "tanjaJikgyeong",minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Float	,inputFormat: "num-dot"},
		  	{id: "sayongYn"			,name: "사용여부"	,field: "sayongYn"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "bigo"				,name: "비고"		,field: "bigo"			,minWidth: 500	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		];

		// instantiate SlickGrid and SlickDataView
		educationTypeCodeMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		educationTypeCodeMng.grid01 = new Slick.Grid("#educationTypeCodeMng-myGrid01", educationTypeCodeMng.dataView01, educationTypeCodeMng.columns01, educationTypeCodeMng.options01);
		educationTypeCodeMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

		educationTypeCodeMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#educationTypeCodeMng-myContainer01', // DOM element selector, can be an ID or a class name

	        // optionally define some padding and dimensions
	        rightPadding: 0,    // defaults to 0
	        bottomPadding: 90,  // defaults to 20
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
		educationTypeCodeMng.grid01.registerPlugin(educationTypeCodeMng.resizer01);
	  	
	  	// 페이징 처리
	    educationTypeCodeMng.pagination01 = new tui.Pagination('#educationTypeCodeMng-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    educationTypeCodeMng.dataView01.setPagingOptions({ pageSize: 20 });
	    educationTypeCodeMng.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			educationTypeCodeMng.grid01.getEditController().commitCurrentEdit();
			educationTypeCodeMng.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	  	
		// 총 건수 초기화
	    $('#educationTypeCodeMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (educationTypeCodeMng.createHeaderRow01) educationTypeCodeMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		educationTypeCodeMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			educationTypeCodeMng.grid01.updateRowCount();
			educationTypeCodeMng.grid01.render();
			
			// 총 건수 표시
			$('#educationTypeCodeMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			educationTypeCodeMng.pagination01.reset(args.itemCount);
		});
		
		educationTypeCodeMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			educationTypeCodeMng.grid01.invalidateRows(args.rows);
			educationTypeCodeMng.grid01.render();
		});
		
		educationTypeCodeMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    educationTypeCodeMng.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			educationTypeCodeMng.pagination01.movePageTo(1);
		});

		educationTypeCodeMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = educationTypeCodeMng.pagination01.getCurrentPage();
			var activeRow = educationTypeCodeMng.grid01.activeRow + (educationTypeCodeMng.pagination01._options.itemsPerPage * (educationTypeCodeMng.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") educationTypeCodeMng.dataView01.items[activeRow].stat = "U";
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/education/support/ammo/typeCodeMng/selectTypeCodeList.do",
			data : {
				s_jangbiGb	: $("#educationTypeCodeMng").find("#s_jangbiGb").val(),
				s_name		: $("#educationTypeCodeMng").find("#s_name").val(),
			},
			success : educationTypeCodeMng.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		educationTypeCodeMng.initGrid01();
		
		educationTypeCodeMng.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < educationTypeCodeMng.data01.length; i++){
			educationTypeCodeMng.data01[i].stat 	= "R";
			educationTypeCodeMng.data01[i].id 		= "id_" + i;
			educationTypeCodeMng.data01[i].no 		= i + 1;
			educationTypeCodeMng.data01[i].sort 	= (educationTypeCodeMng.data01[i].sort) ? educationTypeCodeMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		educationTypeCodeMng.dataView01.beginUpdate();
		educationTypeCodeMng.dataView01.setItems(educationTypeCodeMng.data01);
		educationTypeCodeMng.dataView01.endUpdate();
		
		educationTypeCodeMng.grid01.setFocus();
		educationTypeCodeMng.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd01 : function() {
		// 변경사항 반영
		educationTypeCodeMng.grid01.getEditController().commitCurrentEdit();

		var item = {
				stat			: "C",
				id				: "id_" + (new Date()).getTime(),
				sayongYn		: "Y",
				};
		educationTypeCodeMng.dataView01.beginUpdate();
		educationTypeCodeMng.dataView01.addItem(item);
		educationTypeCodeMng.dataView01.endUpdate();
		
		educationTypeCodeMng.grid01.setFocus();
		educationTypeCodeMng.grid01.invalidate();
		
		// 마지막 페이지로 이동
		educationTypeCodeMng.pagination01.reset(educationTypeCodeMng.dataView01.items.length);
		educationTypeCodeMng.dataView01.setPagingOptions({ pageNum: educationTypeCodeMng.pagination01._getLastPage() - 1 });
		educationTypeCodeMng.pagination01.movePageTo(educationTypeCodeMng.pagination01._getLastPage());
		educationTypeCodeMng.grid01.scrollRowIntoView((educationTypeCodeMng.dataView01.items.length - (educationTypeCodeMng.pagination01._options.itemsPerPage * (educationTypeCodeMng.pagination01._getLastPage() - 1))) - 1);
		educationTypeCodeMng.grid01.setActiveCell((educationTypeCodeMng.dataView01.items.length - (educationTypeCodeMng.pagination01._options.itemsPerPage * (educationTypeCodeMng.pagination01._getLastPage() - 1))) - 1, 1);
	},
	
	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (educationTypeCodeMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (educationTypeCodeMng.grid01.activeRow === undefined || educationTypeCodeMng.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			educationTypeCodeMng.grid01.getEditController().commitCurrentEdit();
			
			var activePage = educationTypeCodeMng.pagination01.getCurrentPage();
			var activeRow = educationTypeCodeMng.grid01.activeRow + (educationTypeCodeMng.pagination01._options.itemsPerPage * (educationTypeCodeMng.pagination01.getCurrentPage() - 1));
			
			// 신규  Row이면 바로 삭제
			if (educationTypeCodeMng.grid01.data.items[activeRow].stat == "C") {
				educationTypeCodeMng.dataView01.deleteItem(educationTypeCodeMng.grid01.data.items[activeRow].id);
				educationTypeCodeMng.grid01.invalidate();
				educationTypeCodeMng.pagination01.reset(educationTypeCodeMng.grid01.data.items.length);
				educationTypeCodeMng.pagination01.movePageTo(activePage);
				return;
			}

			// 사용중 코드 확인
			if (educationTypeCodeMng.grid01.data.items[activeRow].sayongYn == "Y") {
				warningModal.show("확인", "사용중인 탄종코드는 삭제할 수 없습니다.");
				$("#warningModal").find(".confirm").off("click").on("click", function() {
					educationTypeCodeMng.grid01.scrollRowIntoView(activeRow);
				});
				return;
			}
			
			confirmModal.show("삭제확인", "[" + educationTypeCodeMng.grid01.data.items[activeRow].tanjongNm + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/education/support/ammo/typeCodeMng/deleteTypeCode.do",
					data : educationTypeCodeMng.grid01.data.items[activeRow],
					success : educationTypeCodeMng.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			educationTypeCodeMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		educationTypeCodeMng.grid01.getEditController().commitCurrentEdit();

		var data = [];
		if (!educationTypeCodeMng.checkValid01(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}
		
		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/education/support/ammo/typeCodeMng/saveTypeCode.do",
				data : {"dataList": JSON.stringify(data)},
				success : educationTypeCodeMng.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			educationTypeCodeMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = educationTypeCodeMng.grid01.data.items;
		for (var i = 0; i < items.length; i++) {
			educationTypeCodeMng.grid01.scrollRowIntoView((items.length - (educationTypeCodeMng.pagination01._options.itemsPerPage * (educationTypeCodeMng.pagination01._getLastPage() - 1))) - 1);
			educationTypeCodeMng.grid01.setActiveCell((educationTypeCodeMng.dataView01.items.length - (educationTypeCodeMng.pagination01._options.itemsPerPage * (educationTypeCodeMng.pagination01._getLastPage() - 1))) - 1, 1);

			var activePage = parseInt(i / educationTypeCodeMng.pagination01._options.itemsPerPage) + 1;
			var activeRow = i % educationTypeCodeMng.pagination01._options.itemsPerPage;
			
			if (items[i].stat == "C" || items[i].stat == "U") {
				educationTypeCodeMng.pagination01.movePageTo(activePage);
				
				// 탄종코드
				if (items[i].dodicCd == null || items[i].dodicCd.trim() === "") {
					warningModal.show("확인", "탄종코드를 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						educationTypeCodeMng.grid01.scrollRowIntoView(activeRow);
						educationTypeCodeMng.grid01.setActiveCell(activeRow, 2);
					});
					return false;
				}
				// 입력한 탄종코드가 리스트에 존재하는지 확인
				var count = items.reduce((acc, curr) => {
					if (curr["dodicCd"] == items[i].dodicCd) {
						return (acc + 1);
					}
					return acc;
				}, 0);
				if (count > 1) {
					warningModal.show("확인", "이미 입력된 탄종코드입니다.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						educationTypeCodeMng.grid01.scrollRowIntoView(activeRow);
						educationTypeCodeMng.grid01.setActiveCell(activeRow, 1);
					});
					return false;
				}
				// 탄종명
				if (items[i].tanjongNm == null || items[i].tanjongNm.trim() === "") {
					warningModal.show("확인", "탄종명을 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						educationTypeCodeMng.grid01.scrollRowIntoView(activeRow);
						educationTypeCodeMng.grid01.setActiveCell(activeRow, 3);
					});
					return false;
				}
				
				data.push(items[i]);
			}
		}
		
		return true;
	},

	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (educationTypeCodeMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("탄종코드리스트", educationTypeCodeMng.grid01.getColumns(), educationTypeCodeMng.dataView01.getItems(), educationTypeCodeMng.menuInfo);
		}
	},
};
</script>
