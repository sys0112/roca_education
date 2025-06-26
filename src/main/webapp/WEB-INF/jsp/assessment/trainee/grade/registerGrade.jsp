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

<div class="page-content" id="assessmentRegisterGrade" style="padding: 0.25rem 3px 3px 3px">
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

	
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row">
				<div class="col-sm-12">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">엑셀 업로드</div>
						</div>
						<div class="card mb-1 warning-message">
							  <p style="color: red;">※ 엑셀 업로드가 완료되면 데이터 목록이 표시됩니다. 내용을 확인하신 후, <strong>[저장]</strong> 버튼을 <strong>반드시</strong> 눌러야 데이터가 반영됩니다.</p>
						</div>
						<div class="col-sm-11 text-end">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnUploadExcel"><i class="bx bx-upload"></i>엑셀업로드</button>
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave02"><i class="bx bx-save"></i>저장</button>									
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm d-flex" id="assessmentRegisterGrade-myContainer01">
							<div id="assessmentRegisterGrade-myGrid01" class="slick-container alpine-theme"></div>
						</div>
						<div id="assessmentRegisterGrade-pagination01" class="tui-pagination"></div>
					</div>
				</div>
			</div>
		</div>
	</div>

	<!-- 파일 선택 실행용-->
	<input type="file" name="uploadFile" id="uploadFile" class="d-none" accept=".xls,.xlsx," onchange="assessmentRegisterGrade.uploadExcel();" />		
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
	assessmentRegisterGrade.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// flatpickr 설정
	//---------------------------------------------------
    //flatpickr($('#educationEnrollCourse').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	assessmentRegisterGrade.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------

	// 엑셀업로드
	$('#assessmentRegisterGrade').find("#btnUploadExcel").on("click", function() {
		assessmentRegisterGrade.uploadFile();
	});
	// 저장
	$('#assessmentRegisterGrade').find("#btnSave02").on("click", function() {
		// 입력기간 확인 및 함수실행
		assessmentRegisterGrade.dataSave02();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//educationEnrollCourse.selectList01();
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var assessmentRegisterGrade = {
	//---------------------------------------------------
	// 페이지 변수
	//---------------------------------------------------
	menuInfo : null,
	resizer01 : null,
	grid01 : null,
	dataView01 : null,
	data01 : {},
	columns01 : [],
	options01 : {
		editable: false,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
	},
	
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		assessmentRegisterGrade.initGrid01();
	},
	
	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (assessmentRegisterGrade.dataView01) assessmentRegisterGrade.dataView01.destroy();
		if (assessmentRegisterGrade.grid01) assessmentRegisterGrade.grid01.destroy();


		assessmentRegisterGrade.columns01 = [
		  	{id: "no"				,name: "No."							,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "gwajeongGb"		,name: "과정구분"							,field: "gwajeongGb"	,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "sagwanNo"			,name: "후보생번호"						,field: "sagwanNo"		,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "kname"			,name: "성명"								,field: "kname"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "cname"			,name: "한자이름"							,field: "cname"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "birthDt"			,name: "생년월일"							,field: "birthDt"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "hyeolaekType"		,name: "혈액형"							,field: "hyeolaekType"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "hakgundanNm"		,name: "학군단"							,field: "hakgundanNm"	,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "gisu"				,name: "기수"								,field: "gisu"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "gyeolgwaGb"		,name: "최종 임관여부"						,field: "gyeolgwaGb"	,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "imgwanGyegeup"	,name: "임관계급"							,field: "imgwanGyegeup"	,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "gunbeon"			,name: "군번"								,field: "gunbeon"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "byeonggwaCd"		,name: "병과분류"							,field: "byeonggwaCd"	,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "bigo"				,name: "비고"								,field: "bigo"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text}
	  	];

		// instantiate SlickGrid and SlickDataView
		assessmentRegisterGrade.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		assessmentRegisterGrade.grid01 = new Slick.Grid("#assessmentRegisterGrade-myGrid01", assessmentRegisterGrade.dataView01, assessmentRegisterGrade.columns01, assessmentRegisterGrade.options01);
		assessmentRegisterGrade.grid01.setSelectionModel(new Slick.RowSelectionModel({ selectActiveRow: false }));

		assessmentRegisterGrade.resizer01 = new Slick.Plugins.Resizer({
		 	container: '#assessmentRegisterGrade-myContainer01', // DOM element selector, can be an ID or a class name
		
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
		assessmentRegisterGrade.grid01.registerPlugin(assessmentRegisterGrade.resizer01);
		
	  	// 페이징 처리
	    //assessmentRegisterGrade.pagination01 = new tui.Pagination('#assessmentRegisterGrade-pagination01', {
	    //    totalItems: 0,
	    //    itemsPerPage: 20,
	    //    visiblePages: 10,
	    //});
	    //assessmentRegisterGrade.dataView01.setPagingOptions({ pageSize: 20 });
	    //assessmentRegisterGrade.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			//assessmentRegisterGrade.grid01.getEditController().commitCurrentEdit();
			//assessmentRegisterGrade.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });

			// 체크박스 행 선택기 사용하는 경우 전체 선택행 선택해제
			//assessmentRegisterGrade.grid01.setSelectedRows([]);
	    //});
		
		// 총 건수 초기화
	    $('#assessmentRegisterGrade').find('#rowCnt01').text("총 0 건");
	    
		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		assessmentRegisterGrade.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			assessmentRegisterGrade.grid01.updateRowCount();
			assessmentRegisterGrade.grid01.render();
			
			// 총 건수 표시
			$('#assessmentRegisterGrade').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			//assessmentRegisterGrade.pagination01.reset(args.itemCount);
		});
		
		assessmentRegisterGrade.dataView01.onRowsChanged.subscribe(function (e, args) {
			assessmentRegisterGrade.grid01.invalidateRows(args.rows);
			assessmentRegisterGrade.grid01.render();
		});
		
		assessmentRegisterGrade.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    assessmentRegisterGrade.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			assessmentRegisterGrade.pagination01.movePageTo(1);
		});

		assessmentRegisterGrade.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = assessmentRegisterGrade.pagination01.getCurrentPage();
			var activeRow = assessmentRegisterGrade.grid01.activeRow + (assessmentRegisterGrade.pagination01._options.itemsPerPage * (assessmentRegisterGrade.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") assessmentRegisterGrade.dataView01.items[activeRow].stat = "U";
			
		});
		
	},
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------

	selectList01 : function(resultList) {
		// 그리드 초기화
		assessmentRegisterGrade.initGrid01();
		
		assessmentRegisterGrade.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < resultList.length; i++){
			assessmentRegisterGrade.data01[i].stat 	= "R";
			assessmentRegisterGrade.data01[i].id 	= "id_" + i;
			assessmentRegisterGrade.data01[i].no 	= i + 1;
			assessmentRegisterGrade.data01[i].sort 	= (assessmentRegisterGrade.data01[i].sort) ? assessmentRegisterGrade.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		assessmentRegisterGrade.dataView01.beginUpdate();
		assessmentRegisterGrade.dataView01.setItems(assessmentRegisterGrade.data01);
		assessmentRegisterGrade.dataView01.endUpdate();
		
		assessmentRegisterGrade.grid01.setFocus();
		assessmentRegisterGrade.grid01.invalidate();
		
		// 첫번째 Row 선택
		assessmentRegisterGrade.grid01.setActiveCell(0, 0);
	},
	
	//---------------------------------------------------
	// 파일선택버튼 실행
	//---------------------------------------------------
	uploadFile : function() {
		console.log("11111111111111111111111");
		$("#assessmentRegisterGrade").find("#uploadFile").trigger("click");
	},
	
	//---------------------------------------------------
	// 엑셀업로드
	//---------------------------------------------------
	uploadExcel : function() {
		var activeRow = assessmentRegisterGrade.grid01.activeRow;		// 그리드01 현재 Row
		var item = assessmentRegisterGrade.grid01.data.items[activeRow];
		
		var regexp = new RegExp("(.*?)\.(xls|xlsx$)");
		var maxSize = 1048576*10; // 10MB
		
		var formData = new FormData();
		var jsonData = item;
		var inputFile = $("#assessmentRegisterGrade").find("#uploadFile");
		var files = inputFile[0].files;
		
		if (files.length == 0) return;
		
		// 확장자, 사이즈 검사
		if(!regexp.test(files[0].name)){
			warningModal.show("확인", "해당 종류의 파일은 업로드할 수 없습니다.");
			return;
		}
		if(files[0].size > maxSize){
			warningModal.show("확인", "파일 용량이 10MB를 초과하였습니다.");
			return;
		}
		
		formData.append("file", files[0]);
		
		$.ajax({
			url : contextRoot + "/assessment/trainee/grade/registerGrade/uploadExcel.do",
			processData : false,
			contentType : false,
			data : formData,
			type : 'POST',
			success : function(responseData){
				//----------------------------------------
				// 세션 종료 체크
				//----------------------------------------
				
				console.log("1111111111111111111111");
				// 결과 메시지 처리
				if (responseData.resultCode == "0") {
					alertModal.show("확인", responseData.resultMsg);
					const mappedList = assessmentRegisterGrade.convertToMappedData(responseData.dataList);
					assessmentRegisterGrade.selectList01(mappedList);
					console.log(responseData.dataList);
				} else {
					dangerModal.show("확인", responseData.resultMsg);
				}
				
				// 파일 초기화
				$("#assessmentRegisterGrade").find("#uploadFile").val("");
			}
		});


	},
	//---------------------------------------------------
	// 엑셀 한글 컬럼 그리드와 매핑
	//---------------------------------------------------
	convertToMappedData : function(dataList) {
		const columnMapping = {
			"NO.": "no",
			"후보생번호": "sagwanNo",
			"성명": "kname",
			"한자이름": "cname",
			"생년월일": "birthDt",
			"혈액형": "hyeolaekType",
			"학군단": "hakgundanNm",
			"기수": "gisu",
			"최종 임관여부": "gyeolgwaGb",
			"임관계급": "imgwanGyegeup",
			"군번": "gunbeon",
			"병과분류": "byeonggwaCd",
			"비고": "bigo"
		};

		return dataList.map(item => {
			const mappedItem = {};
			for (const key in item) {
				const newKey = columnMapping[key] || key;
				mappedItem[newKey] = item[key];
			}
			return mappedItem;
		});
	},
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave02 : function() {
		// 변경사항 반영
		assessmentRegisterGrade.grid01.getEditController().commitCurrentEdit();
		var data = [];
		if (!assessmentRegisterGrade.checkValid01(data)) return;
		const countData = data.length;
		if (countData == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}
		const message = countData + "명의 데이터를 저장하시겠습니까?"
		confirmModal.show("저장확인", message);
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/assessment/trainee/grade/registerGrade/saveExcelData.do",
				data : {"dataList": JSON.stringify(data)},
				success : assessmentRegisterGrade.saveCallback02
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback02 : function(responseData) {
		var activeRow01 = assessmentRegisterGrade.grid01.activeRow;
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 그리드 초기화
			assessmentRegisterGrade.initGrid01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	checkValid01 : function(data) {
		var items = assessmentRegisterGrade.grid01.data.items;
		if (items.length == 0){
			warningModal.show("확인", "업로드된 데이터가 없습니다. 엑셀 파일을 먼저 업로드해 주세요.");
			return false;
		}

		for (var i = 0; i < items.length; i++) {
			assessmentRegisterGrade.grid01.scrollRowIntoView(items.length - 1);
			assessmentRegisterGrade.grid01.setActiveCell(items.length - 1, 0);
			data.push(items[i]);
		}
		
		return true;
	},
}
</script>