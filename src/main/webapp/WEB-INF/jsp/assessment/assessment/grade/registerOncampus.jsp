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

<div class="page-content gap-2" id="registerOncampus"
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
						<input type="text" class="form-control form-control-sm" name="s_gwamokCd" id="s_gwamokCd" placeholder="과목코드" title="과목코드" >
						<button type="button" class="btn btn-sm btn-outline-primary" id="btnSelect02">
							<i class="bx bx-search"></i>
						</button>
						<input type="text" class="form-control form-control-sm" name="s_gwamokNm" id="s_gwamokNm" placeholder="과목 이름" title="과목 이름" readonly disabled tabindex="-1">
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
			<div class="card col-sm-6 overflow-scroll gap-2"
				style="height: 200px; padding: 8px; margin-bottom: 0">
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
					<div class="col-sm-12" id="registerOncampus-myContainer01">
						<div id="registerOncampus-myGrid01"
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
					<div class="col-sm-12" id="registerOncampus-myContainer02">
						<div id="registerOncampus-myGrid02"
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
	<div
		class="card card-body d-flex flex-row align-items-center justify-content-center gap-2 mb-2 w-100">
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
				<div class="col-sm d-flex" id="registerOncampus-myContainer03">
					<div id="registerOncampus-myGrid03"
						class="slick-container alpine-theme"></div>
				</div>
				<div id="registerOncampus-pagination01" class="tui-pagination"></div>
			</div>
		</div>
	</div>
</div>
<script>	
	$(document).ready(function() {
		//---------------------------------------------------
		// 이벤트 핸들러
		//---------------------------------------------------
		$('#registerOncampus').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
			$('#registerOncampus').find('#s_hunryeonChasu').setCommonCodeList({
					url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
					,valueField  : 'chasu'
					,labelField  : 'hunryeonNm'
					,s_year      : $('#registerOncampus').find("#s_year").val()
					,s_gwajeongGb: $('#registerOncampus').find("#s_gwajeongGb").val()
			});
		});

		$('#registerOncampus').find('#s_gwajeongGb').setCommonCodeList({
			daeCd  	 : 'DC010'
			,item02		 : "Y"
			,sayongYn 	 : "Y"
			,item03		 : "110"
			,callbackFunc : function() {
				//훈련명 조회
				$('#registerOncampus').find('#s_hunryeonChasu').setCommonCodeList({
					url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
					,valueField  : 'chasu'
					,labelField  : 'hunryeonNm'
					,s_year      : $('#registerOncampus').find("#s_year").val()
					,s_gwajeongGb: $('#registerOncampus').find("#s_gwajeongGb").val()
				});
			}
		});

		$('#registerOncampus').find("#s_year").on("change", function(e) {
			// 훈련명 select 설정
			$('#registerOncampus').find('#s_hunryeonChasu').setCommonCodeList({
					url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
					,valueField  : 'chasu'
					,labelField  : 'hunryeonNm'
					,s_year      : $('#registerOncampus').find("#s_year").val()
					,s_gwajeongGb: $('#registerOncampus').find("#s_gwajeongGb").val()
			});
		});

		$('#registerOncampus').find('#s_gwajeongGb').setCommonCodeList({
			daeCd  	 : 'DC010'
			,item02		 : "Y"
			,sayongYn 	 : "Y"
			,item03		 : "110"
			,callbackFunc : function() {
				//훈련명 조회
				$('#registerOncampus').find('#s_hunryeonChasu').setCommonCodeList({
					url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
					,valueField  : 'chasu'
					,labelField  : 'hunryeonNm'
					,s_year      : $('#registerOncampus').find("#s_year").val()
					,s_gwajeongGb: $('#registerOncampus').find("#s_gwajeongGb").val()
				});
			}
		});

		// 조회
		$('#registerOncampus').find("#btnSelect01").on("click", function() {
			registerOncampus.selectList01();
		});
		$('#registerOncampus').find("#btnSelect02").on("click", function() {
			registerOncampus.selectList02();
		});
		$('#registerOncampus').find("#btnSelect03").on("click", function() {
			registerOncampus.selectList03();
		});
		function mergeFormatter(row, cell, value, columnDef, dataContext) {
		// 첫 번째 행이 아니고, 이전 행의 gwamokNm과 동일하면 빈 문자열 반환
			if (row > 0) {
				var prevItem = registerOncampus.dataView01.getItem(row - 1);
				if (prevItem && prevItem.gwamokNm === value) {
					return "";
				}
			}
			// 첫 번째 행이거나 이전 행과 값이 다르면, 중앙 정렬하여 표시
			return '<div style="text-align:center; vertical-align:middle;">' + value + '</div>';
		}
		var registerOncampus = {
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
				editable: false,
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
				createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
			},
			
			damdangGbList : [],
			sodaeCdList : [],

			initGrid01 : function() {
				if (registerOncampus.dataView01) registerOncampus.dataView01.destroy();
				if (registerOncampus.grid01) registerOncampus.grid01.destroy();

				registerOncampus.columns01 = [
					{id: "no", name: "No.", field: "no", maxWidth: 40, cssClass: "text-center", resizable: false, sortable: false},
					{id: "gwamokNm", name: "과목명", field: "gwamokNm", minWidth: 100, cssClass: "", resizable: true, sortable: false, formatter: mergeFormatter},
					{id: "gwajeNoNm", name: "세부과제", field: "gwajeNoNm", minWidth: 100, cssClass: "", resizable: true, sortable: false},
					{id: "panjeongMethod", name: "평가", field: "panjeongMethod", minWidth: 60, cssClass: "text-center", resizable: true, sortable: false,
						formatter: function(row, cell, value, columnDef, dataContext) {
							if(value == "01") return "절대평가";
							else if(value == "02") return "상대평가";
							else return "";
						}
					},
					{id: "baejeom", name: "점수", field: "baejeom", minWidth: 60, cssClass: "text-center", resizable: true, sortable: false}
				];

				// instantiate SlickGrid and SlickDataView
				registerOncampus.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
				registerOncampus.grid01 = new Slick.Grid(
					"#registerOncampus-myGrid01", 
					registerOncampus.dataView01, 
					registerOncampus.columns01, 
					registerOncampus.options01
				);
				registerOncampus.grid01.setSelectionModel(new Slick.RowSelectionModel());

				registerOncampus.resizer01 = new Slick.Plugins.Resizer({
					container: '#registerOncampus-myContainer01',
					rightPadding: 0,
					bottomPadding: 30,
					minHeight: 180,
					minWidth: 300
				});
				registerOncampus.grid01.registerPlugin(registerOncampus.resizer01);

				// 총 건수 초기화
				$('#registerOncampus').find('#rowCnt01').text("총 0 건");

				//---------------------------------------------------
				// 그리드 이벤트 처리
				//---------------------------------------------------
				registerOncampus.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
					registerOncampus.grid01.updateRowCount();
					registerOncampus.grid01.render();
					$('#registerOncampus').find('#rowCnt01').text("총 " + args.itemCount + " 건");
				});

				registerOncampus.dataView01.onRowsChanged.subscribe(function (e, args) {
					registerOncampus.grid01.invalidateRows(args.rows);
					registerOncampus.grid01.render();
				});

				registerOncampus.grid01.onDblClick.subscribe(function (e, args) {
					var item = registerOncampus.dataView01.getItem(args.row);
					if (item) {
						// 세부과제 더블클릭 처리
					}
				});
			},

			initGridAll : function() {
				this.initGrid01();
				// registerOncampus.initGrid02();
			},

			//---------------------------------------------------
			// 리스트 조회
			//---------------------------------------------------
			selectList01 : function() {
				openModalPopup('searchUserModal');
				$("#searchUserModal").find(".confirm").on("click", function(e) {
					if (searchUserModal.setReturnItem()) {
						var returnItem = searchUserModal.returnItem;
						
						// 사용자 ID와 이름 설정
						$('#registerOncampus').find("#s_userId").val(returnItem.userId);
						$('#registerOncampus').find("#s_userNm").val(returnItem.userNm);
						closeModalPopup('searchUserModal');
					}
				});
			},
			selectList02 : function() {
				openModalPopup('searchSubjectModal');
				$("#searchSubjectModal").find(".confirm").on("click", function(e) {
					if (searchSubjectModal.setReturnItem()) {
						var returnItem = searchSubjectModal.returnItem;
						
						// 과목 코드와 과목명 설정
						$('#registerOncampus').find("#s_gwamokCd").val(returnItem.gwamokCd);
						$('#registerOncampus').find("#s_gwamokNm").val(returnItem.gwamokNm);
						closeModalPopup('searchSubjectModal');
					}
				});
			},
			selectList03 : function() {
				var ajaxOption = {
					url : contextRoot + "/assessment/assessment/standard/registerChecklist/selectSubjectList.do",
					data : {
						s_year: $('#registerOncampus').find("#s_year").val(),
						s_gwajeongGb: $('#registerOncampus').find("#s_gwajeongGb").val(),
						s_hunryeonChasu: $('#registerOncampus').find("#s_hunryeonChasu").val(),
						adminYn: "${LoginUserVO.assessmentAdminYn}",
						userId: "${LoginUserVO.userId}"
					},
					success : function(responseData) {
						if (responseData && responseData.resultList) {
							var resultList = responseData.resultList;
							// 결과 데이터 처리
							// NYEONDO, GWAJEONG_GB, CHASU, GWAMOK_CD, GWAJE_CD, GWAJE_NO, 
							// GWAJE_NM, GWAJE_NO_NM, BAEJEOM, BIGO, GWAMOK_NM, PANJEONG_METHOD 사용 가능
							registerOncampus.selectList03Callback(responseData, resultList);
						}
					}
				};
				ajaxRequest(ajaxOption);
			},
			// resultList 데이터에 맞춰 그리드 행을 추가하는 콜백 함수
			selectList03Callback : function(responseData, resultList) {
				// 그리드 초기화
				registerOncampus.initGrid01();
				
				// 각 행에 필요한 값 추가 (stat, id, no, sort)
				for (var i = 0; i < resultList.length; i++){
					resultList[i].stat = "R";
					resultList[i].id = "id_" + i;
					resultList[i].no = i + 1;
					resultList[i].sort = resultList[i].sort ? resultList[i].sort + "" : "";
				}
				
				// DataView 업데이트
				registerOncampus.dataView01.beginUpdate();
				registerOncampus.dataView01.setItems(resultList);
				registerOncampus.dataView01.endUpdate();
				
				// 그리드에 포커스 및 활성 셀 설정
				registerOncampus.grid01.setFocus();
				registerOncampus.grid01.invalidate();
				registerOncampus.grid01.setActiveCell(0, 0);
			}
		}
	})
</script>