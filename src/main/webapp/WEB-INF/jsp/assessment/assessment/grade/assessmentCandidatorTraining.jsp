<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<%-- 오늘날짜 yyyy-MM-dd --%>
<c:set var="now" value="<%=new java.util.Date()%>" />
<c:set var="SYSDATE">
	<fmt:formatDate value="${now}" pattern="yyyy-MM-dd" />
</c:set>


<div class="page-content gap-2" id="acessmentCandidatorTraining"
	style="padding: 10px 3px 3px 3px">
	<!--breadcrumb-->
	<div class="page-breadcrumb d-none d-sm-flex align-items-center mb-1">
		<div class="">
			<nav aria-label="breadcrumb">
				<ol class="breadcrumb mb-0 p-0">
					<li class="breadcrumb-item" style="font-size: 14px;"><i
						class="bx bx-home-alt"></i></li>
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
		<div class="card-body d-flex flex-row gap-4" style="padding: 8px;">
			<!-- 좌측 -->
			<div class="d-flex flex-column align-items-left gap-2">
				<!-- 윗줄 -->
				<div class="d-flex flex-column gap-2 w-80">
					<div
						class="d-flex flex-row align-items-center flex-wrap gap-2 w-100">
						<div class="col-4 d-flex gap-2">
							<input type="number" size="4" maxlength="4" value="${SYSDATE.substring(0, 4)}" class="form-control form-control-sm text-center" name="s_year" id="s_year" title="연도 입력" />
							<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택">
								<option value="" disabled selected hidden>과정구분</option>
							</select>
						</div>
						<div class="d-flex align-items-center gap-2 flex-fill">
							<input type="text" class="form-control form-control-sm" name="s_userId" id="s_userId" placeholder="사용자 아이디" title="사용자 아이디">
							<button type="button" class="btn btn-sm btn-outline-primary" id="btnSelect01">
								<i class="bx bx-search"></i>
							</button>
							<input type="text" class="form-control form-control-sm" name="s_userNm" id="s_userNm" placeholder="사용자 이름" title="사용자 이름" readonly disabled tabindex="-1">
						</div>
					</div>
				</div>
				<!-- 아랫줄 -->
				<div
					class="d-flex flex-row align-items-center flex-wrap gap-2 w-100">
					<div class="col-sm-4">
						<select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="훈련명 선택">
							<option value="" disabled selected hidden>훈련명</option>
						</select>
					</div>
					<div class="d-flex flex-row col-4 flex-fill gap-2">
						<input type="text" class="form-control form-control-sm" name="s_gwamokCd" id="s_gwamokCd" placeholder="과목코드" title="과목코드">
						<button type="button" class="btn btn-sm btn-outline-primary" id="btnSelect02">
							<i class="bx bx-search"></i>
						</button>
						<input type="text" class="form-control form-control-sm" name="s_gwamokNm" id="s_gwamokNm" placeholder="과목 이름" title="과목 이름"  readonly disabled tabindex="-1">
					</div>
				</div>
			</div>
			<!-- 조회 버튼 영역 -->
			<div class="d-flex align-items-start">
				<button type="button" class="btn btn-sm btn-outline-primary"
					id="btnSelect03">
					<i class="bx bx-search"></i> 조회
				</button>
			</div>
		</div>
	</div>
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body d-flex flex-row gap-2" style="padding: 8px;">
			<div class="card col-sm-6 overflow-scroll gap-2" style="height: 200px; padding: 8px; margin-bottom: 0">
				<div class="d-flex flex-row align-item-center">
					<div class="d-flex flex-row w-60">
						<div class="font-14 text-primary">
							<i class="bx bx-right-arrow"></i>
						</div>
						<div>
							과목별 세부과제 <span class="text-danger">( 성적입력할 과제를 더블클릭하세요 )</span>
						</div>
					</div>
					<div class="col-sm text-end w-10" id="rowCnt01">총 0 건</div>
				</div>
				<div class="row align-items-center">
					<div class="col-sm-12" id="gradeacessmentCandidatorTraining-myContainer01">
						<div id="acessmentCandidatorTraining-myGrid01"
							class="slick-container alpine-theme"></div>
					</div>
				</div>
			</div>

			<div class="card col-sm-6 overflow-scroll gap-2"
				style="height: 200px; padding: 8px; margin-bottom: 0">
				<div class="d-flex flex-row align-items-center">
					<div class="col-sm-6 d-flex">
						<div class="font-14 text-primary">
							<i class="bx bx-right-arrow"></i>
						</div>
						<div class="ms-1">등급조회</div>
					</div>
				</div>
				<div class="row align-items-center">
					<div class="col-sm-12" id="gradeacessmentCandidatorTraining-myContainer02">
						<div id="gradeacessmentCandidatorTraining-myGrid02"
							class="slick-container alpine-theme"></div>
					</div>
				</div>
			</div>
		</div>
	</div>
	<!-- 평가상세 -->
	<div class="card mb-1 w-100" style="height: 120px;">
		<div class="card-body d-flex align-items-center justify-content-center" style="padding:0;">
			<div class="row g-0 w-100 h-100">
				<!-- 왼쪽 열 -->
				<div class="col-4 pe-2 d-flex flex-column gap-1">
					<!-- 평가세부 라벨 -->
					<div class="row g-0 h-100">
						<div
							class="col-4 fw-bold d-flex align-items-center justify-content-center"
							style="background-color: #cfe2ff;">평가내용</div>
						<div class="col-8 d-flex align-items-start ps-2 py-1">
							<div
								class="w-100 h-100 d-flex align-items-center justify-content-center"
								style="min-height: 90px; white-space: pre-wrap;">PYEONGGA_NAEYONG</div>
						</div>
					</div>
				</div>

				<!-- 오른쪽 열 -->
				<div class="col-8 ps-2 d-flex flex-column flex-fill">
					<!-- 과제특성 -->
					<div class="d-flex flex-column h-100">
						<!-- 과제특성 행 -->
						<div class="row g-0 flex-grow-1" style="height: calc(100%/ 3);">
							<div
								class="col-12 d-flex align-items-center h-100 flex-nowrap gap-2">
								<label
									class="fw-bold d-flex align-items-center justify-content-center h-100 gap-2"
									style="background-color: #cfe2ff; width: 115px; box-sizing: border-box;">과제특성</label>
								<div class="d-flex align-items-center flex-grow-1">
									<input type="checkbox" class="form-check-input"
										style="box-sizing: border-box;"> <span class="ms-2">BAEJEOM</span>
								</div>
							</div>
						</div>

						<!-- 평가제명 / 평가방법/ 가감점 사용 -->
						<div class="row g-0 flex-grow-1" style="height: calc(100%/ 3);">
							<div class="col-4 d-flex align-items-center h-100 flex-nowrap">
								<label
									class="fw-bold d-flex align-items-center justify-content-center h-100"
									style="background-color: #cfe2ff; width: 115px; box-sizing: border-box;">평가배점</label>
								<div class="d-flex align-items-center flex-grow-1">
									<span class="ms-2">BAEJEOM</span>
								</div>
							</div>
							<div class="col-4 d-flex align-items-center h-100 flex-nowrap">
								<label
									class="fw-bold d-flex align-items-center justify-content-center h-100"
									style="background-color: #cfe2ff; width: 115px; box-sizing: border-box;">평가방법</label>
								<div class="d-flex align-items-center flex-grow-1">
									<select class="form-select form-select-sm"
										style="border: none; box-sizing: border-box;">
										<option>PYONGGA_METH</option>
									</select>
								</div>
							</div>
							<div class="col-4 d-flex align-items-center h-100 flex-nowrap">
								<label
									class="fw-bold d-flex align-items-center justify-content-center h-100"
									style="background-color: #cfe2ff; width: 115px; box-sizing: border-box;">가감점사용</label>
								<div
									class="d-flex align-items-center justify-content-center flex-grow-1">
									<input type="checkbox" class="form-check-input"
										id="gamjeomTypeNm" style="box-sizing: border-box;">
								</div>
							</div>
						</div>

						<!-- 평가구분 / 입력방법 / 가감점 기준-->
						<div class="row g-0 flex-grow-1" style="height: calc(100%/ 3);">
							<div class="col-4 d-flex align-items-center h-100 flex-nowrap">
								<label
									class="fw-bold d-flex align-items-center justify-content-center h-100"
									style="background-color: #cfe2ff; width: 115px; box-sizing: border-box;">평가구분</label>
								<div class="d-flex align-items-center flex-grow-1">
									<select class="form-select form-select-sm"
										style="border: none; box-sizing: border-box;">
										<option>PYEONGGA_GB</option>
									</select>
								</div>
							</div>
							<div class="col-4 d-flex align-items-center h-100 flex-nowrap">
								<label
									class="fw-bold d-flex align-items-center justify-content-center h-100"
									style="background-color: #cfe2ff; width: 115px; box-sizing: border-box;">입력방법</label>
								<div class="d-flex align-items-center flex-grow-1">
									<select class="form-select form-select-sm"
										style="border: none; box-sizing: border-box;">
										<option>INPUT_METHOD</option>
									</select>
								</div>
							</div>
							<div class="col-4 d-flex align-items-center h-100 flex-nowrap">
								<label
									class="fw-bold d-flex align-items-center justify-content-center h-100"
									style="background-color: #cfe2ff; width: 115px; box-sizing: border-box;">가감점기준</label>
								<div class="d-flex align-items-center flex-grow-1">
									<input type="text" class="form-control form-control-sm"
										style="border: none; box-sizing: border-box;"
										value="GAMJEOM_TYPE_NM">
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
	<!-- todo id name s_gwajeongGb-->
	<div class="card card-body d-flex flex-row align-items-center justify-content-center gap-2 mb-2 w-100">
		<div class="col-md-2">
			<select class="form-select form-select-sm" name="" id=""
				title="교육대대 선택">
				<option value="" disabled selected hidden>교육대대</option>
			</select>
		</div>
		<div class="col-md-2">
			<select class="form-select form-select-sm" name="" id=""
				title="중대 선택">
				<option value="" disabled selected hidden>중대</option>
			</select>
		</div>
		<div class="col-md-2">
			<select class="form-select form-select-sm" name="" id=""
				title="소대 선택">
				<option value="" disabled selected hidden>소대</option>
			</select>
		</div>
		<div class="col-md-2">
			<select class="form-select form-select-sm" name="" id=""
				title="분대 선택">
				<option value="" disabled selected hidden>분대</option>
			</select>
		</div>
		<div class="col-md-2">
			<select class="form-select form-select-sm" name="" id="" title="제출여부">
				<option value="" disabled selected hidden>제출여부</option>
			</select>
		</div>
		<div class="col-md-1">
			<div class="form-check">
				<input class="form-check-input" type="checkbox" id="submitStatus" name="submitStatus">
				<label class="form-check-label" for="submitStatus">열외여부</label>
			</div>
		</div>
		<div class="col-auto">
			<button type="button" class="btn btn-sm btn-outline-primary w-10"
				id="">
				<i class="bx bx-search"></i> 조회
			</button>
		</div>
	</div>
	<div class="card mb-1 flex-fill">
		<div class="card-body" style="padding: 8px;">
			<div class="row align-items-center mb-2">
				<div class="col-sm-6 d-flex">
					<div class="font-14 text-primary">
						<i class="bx bx-right-arrow"></i>
					</div>
					<div class="ms-1">후보생별 성적입력</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button"
						class="font-14 btn btn-sm btn-outline-primary" id="btnSave01">
						<i class="bx bx-save"></i>저장
					</button>
					<button type="button"
						class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01">
						<i class="bx bx-eraser"></i>삭제
					</button>
					<button type="button"
						class="font-14 btn btn-sm btn-outline-primary" id="btnPubilc01">
						<i class="bx bx-book-add"></i>공개
					</button>
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="acessmentCandidatorTraining-myContainer03">
					<div id="acessmentCandidatorTraining-myGrid03"
						class="slick-container alpine-theme"></div>
				</div>
				<div id="acessmentCandidatorTraining-pagination01" class="tui-pagination"></div>
			</div>
		</div>
	</div>
</div>
<script>
	$(document).ready(function() {
		$('#acessmentCandidatorTraining').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
			$('#acessmentCandidatorTraining').find('#s_hunryeonChasu').setCommonCodeList({
					url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
					,valueField  : 'chasu'
					,labelField  : 'hunryeonNm'
					,s_year      : $('#acessmentCandidatorTraining').find("#s_year").val()
					,s_gwajeongGb: $('#acessmentCandidatorTraining').find("#s_gwajeongGb").val()
			});
		});

		$('#acessmentCandidatorTraining').find('#s_gwajeongGb').setCommonCodeList({
			daeCd  	 : 'DC010'
			,item02		 : "Y"
			,sayongYn 	 : "Y"
			,item03		 : "110"
			,callbackFunc : function() {
				//훈련명 조회
				$('#acessmentCandidatorTraining').find('#s_hunryeonChasu').setCommonCodeList({
					url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
					,valueField  : 'chasu'
					,labelField  : 'hunryeonNm'
					,s_year      : $('#acessmentCandidatorTraining').find("#s_year").val()
					,s_gwajeongGb: $('#acessmentCandidatorTraining').find("#s_gwajeongGb").val()
				});
			}
		});

		//---------------------------------------------------
		// 이벤트 핸들러
		//---------------------------------------------------
		// 조회
		$("#acessmentCandidatorTraining").find("#btnSelect01").on("click", function() {
			acessmentCandidatorTraining.selectList01();
		});
		$('#acessmentCandidatorTraining').find("#btnSelect02").on("click", function() {
			acessmentCandidatorTraining.selectList02();
		});
		$('#acessmentCandidatorTraining').find("#btnSelect03").on("click", function() {
			let params = {};
			
			// 각 값이 있을 때만 파라미터에 추가
			const year = $('#acessmentCandidatorTraining').find("#s_year").val();
			const gwajeongGb = $('#acessmentCandidatorTraining').find("#s_gwajeongGb").val();
			const chasu = $('#acessmentCandidatorTraining').find("#s_hunryeonChasu").val();
			const gwamokCd = $('#acessmentCandidatorTraining').find("#s_gwamokCd").val();
			
			if (year) params.nyeondo = year;
			if (gwajeongGb) params.gwajeongGb = gwajeongGb;
			if (chasu) params.chasu = chasu;
			if (gwamokCd) params.gwamokCd = gwamokCd;
			
			acessmentCandidatorTraining.selectList03(params);
		});

		// 사용자 검색 모달의 이벤트를 추가만 하고 기존 이벤트는 유지
		$("#searchUserModal").find(".confirm").on("click", function(e) {
			if (searchUserModal.setReturnItem()) {
				var returnItem = searchUserModal.returnItem;
				
				// 사용자 ID와 이름 설정
				$('#acessmentCandidatorTraining').find("#s_userId").val(returnItem.userId);
				$('#acessmentCandidatorTraining').find("#s_userNm").val(returnItem.userNm);
				closeModalPopup('searchUserModal');
			}
		});

		// 과목 검색 모달의 이벤트를 추가만 하고 기존 이벤트는 유지
		$("#searchSubjectModal").find(".confirm").on("click", function(e) {
			if (searchSubjectModal.setReturnItem()) {
				var returnItem = searchSubjectModal.returnItem;
				
				// 과목 정보 설정
				$('#acessmentCandidatorTraining').find("#s_gwamokCd").val(returnItem.gwamokCd);
				$('#acessmentCandidatorTraining').find("#s_gwamokNm").val(returnItem.gwamokNm);

				// 모달 닫기
				closeModalPopup('searchSubjectModal');
			}
		});
		var acessmentCandidatorTraining = {
			initGrid01 : function() {
				if (acessmentCandidatorTraining.dataView02) acessmentCandidatorTraining.dataView02.destroy();
				if (acessmentCandidatorTraining.grid01) acessmentCandidatorTraining.grid01.destroy();

				acessmentCandidatorTraining.columns02 = [
					{id: "no"             ,name: "No."        ,field: "no"              ,maxWidth:  40  ,cssClass: "text-center" ,resizable: false ,sortable: false},
					{id: "nyeondo"        ,name: "연도"        ,field: "nyeondo"         ,minWidth: 100  ,hidden: true},
					{id: "gwajeongGb"     ,name: "과정구분"     ,field: "gwajeongGb"      ,minWidth: 100  ,hidden: true},
					{id: "chasu"          ,name: "훈련명"       ,field: "chasu"          ,minWidth: 100  ,hidden: true},
					{id: "gwamokCd"       ,name: "과목코드"     ,field: "gwamokCd"       ,minWidth: 60   ,hidden: true},
					{id: "sebuGwajeCd"    ,name: "세부과제코드"  ,field: "sebuGwajeCd"    ,minWidth: 100  ,hidden: true},
					{id: "sebuGwajeNo"    ,name: "과제번호"     ,field: "sebuGwajeNo"    ,minWidth: 60   ,cssClass: "text-center" ,resizable: true ,sortable: false},
					{id: "sebuGwajeNm"    ,name: "과제명"       ,field: "sebuGwajeNm"    ,minWidth: 100  ,cssClass: ""           ,resizable: true ,sortable: false},
					{id: "baejeom"        ,name: "배점"        ,field: "baejeom"        ,minWidth: 60   ,cssClass: "text-center" ,resizable: true ,sortable: false},
					{id: "bigo"           ,name: "비고"        ,field: "bigo"           ,minWidth: 60   ,cssClass: ""           ,resizable: true ,sortable: false},
				];

				acessmentCandidatorTraining.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
				acessmentCandidatorTraining.grid01 = new Slick.Grid("#acessmentCandidatorTraining-myGrid01", acessmentCandidatorTraining.dataView02, acessmentCandidatorTraining.columns02, acessmentCandidatorTraining.options02);
				acessmentCandidatorTraining.grid01.setSelectionModel(new Slick.RowSelectionModel());

				acessmentCandidatorTraining.resizer02 = new Slick.Plugins.Resizer({
					container: '#acessmentCandidatorTraining-myContainer01',
					rightPadding: 0,    
					bottomPadding: 30,  
					minHeight: 100,     
					minWidth: 300,    
				}

				);
				acessmentCandidatorTraining.grid01.registerPlugin(acessmentCandidatorTraining.resizer02);
				
				// 총 건수 초기화
				$('#acessmentCandidatorTraining').find('#rowCnt01').text("총 0 건");	    

				//---------------------------------------------------
				// 그리드 이벤트 처리
				//---------------------------------------------------
				acessmentCandidatorTraining.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
					acessmentCandidatorTraining.grid01.updateRowCount();
					acessmentCandidatorTraining.grid01.render();
					
					// 총 건수 표시
					$('#acessmentCandidatorTraining').find('#rowCnt01').text("총 " + args.itemCount + " 건");
				});
				
				acessmentCandidatorTraining.dataView02.onRowsChanged.subscribe(function (e, args) {
					acessmentCandidatorTraining.grid01.invalidateRows(args.rows);
					acessmentCandidatorTraining.grid01.render();
				});
				
				acessmentCandidatorTraining.grid01.onSort.subscribe(function (e, args) {
					sortCol = args.sortCol.field;
					
					// using native sort with comparer
					acessmentCandidatorTraining.dataView02.sort(comparer, args.sortAsc);
				});

				acessmentCandidatorTraining.grid01.onCellChange.subscribe(function (e, args) {
					// 해당 Row의 stat="R" 이면 "U"로 변경
					if (args.item.stat == "R") acessmentCandidatorTraining.dataView02.items[args.row].stat = "U";
				});
				
				acessmentCandidatorTraining.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
					var item = acessmentCandidatorTraining.dataView02.getItem(args.rows[0]);
				});
			},
			//---------------------------------------------------
			// 리스트 조회
			//---------------------------------------------------
			selectList01 : function() {
				var ajaxOption = {
						url : contextRoot + "/supervisor/system/auth/userAuthMng/selectUserList.do",
						data : {
							s_userId	: $('#acessmentCandidatorTraining').find("#s_userId").val(),
							s_userNm	: $('#acessmentCandidatorTraining').find("#s_userNm").val(),
						},
						success : acessmentCandidatorTraining.selectListCallback01
				};
				ajaxRequest(ajaxOption);
			},
			selectListCallback01 : function(responseData, resultList) {
				openModalPopup('searchUserModal');
			},
			selectList02 : function(item) {
				var paramMap = new ParamMap();  // ParamMap 객체 생성
				paramMap.put("nyeondo", $('#acessmentCandidatorTraining').find("#s_year").val());
				paramMap.put("gwajeongGb", $('#acessmentCandidatorTraining').find("#s_gwajeongGb").val());
				paramMap.put("chasu", $('#acessmentCandidatorTraining').find("#s_hunryeonChasu").val());
				paramMap.put("gwamokCd", $('#acessmentCandidatorTraining').find("#s_gwamokCd").val());

				var ajaxOption = {
					url : contextRoot + "/assessment/assessment/standard/registerTask/selectGwajeList.do",
					data : paramMap,
					success : acessmentCandidatorTraining.selectListCallback02
				};
				ajaxRequest(ajaxOption);
			},
			selectListCallback02 : function(responseData, resultList) {
				openModalPopup('searchSubjectModal');
			},
			selectList03 : function(item) {
				console.log(item)
				// 훈련명 필수값 체크
				if (!item.chasu) {
					warningModal.show("확인", "훈련명을 선택해 주세요.");
					return;
				}

				var ajaxOption = {
					url : contextRoot + "/assessment/assessment/standard/registerChecklist/selectSubjectDetailList.do",
					data : item,
					success : acessmentCandidatorTraining.selectListCallback03
				};
				ajaxRequest(ajaxOption);
			},
			selectListCallback03 : function(responseData, resultList) {
				console.log(responseData)
				if (responseData.resultCode === "0" && resultList && resultList.length > 0) {
					acessmentCandidatorTraining.initGrid01();
					
					acessmentCandidatorTraining.data02 = resultList;
					
					for (var i = 0; i < acessmentCandidatorTraining.data02.length; i++){
						acessmentCandidatorTraining.data02[i].stat = "R";
						acessmentCandidatorTraining.data02[i].id = "id_" + i;
						acessmentCandidatorTraining.data02[i].no = i + 1;
						acessmentCandidatorTraining.data02[i].sort = (acessmentCandidatorTraining.data02[i].sort) ? acessmentCandidatorTraining.data02[i].sort + "" : "";
					}
					acessmentCandidatorTraining.dataView02.beginUpdate();
					acessmentCandidatorTraining.dataView02.setItems(acessmentCandidatorTraining.data02);
					acessmentCandidatorTraining.dataView02.endUpdate();
					
					acessmentCandidatorTraining.grid01.setFocus();
					acessmentCandidatorTraining.grid01.invalidate();
					
					acessmentCandidatorTraining.grid01.setActiveCell(0, 0);
				} 
			},
		}	
	})
</script>