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

<div class="page-content gap-2 flex-fill h-100" id="registerTraining" style="padding: 10px 3px 3px 3px">
	<!--breadcrumb-->	
	<!-- 검색 영역 -->
	<div class="card mb-1">
		<div class="card-body d-flex flex-row gap-4" style="padding: 8px;">
			<!-- 좌측 -->
			<div class="d-flex flex-column align-items-left gap-2">
				<!-- 윗줄 -->
				<div class="d-flex flex-column gap-2 w-80">
					<div class="d-flex flex-row align-items-center flex-wrap gap-2 w-100">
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
	<div class="card mb-1 flex-fill">
		<div class="card-body d-flex flex-row gap-1" style="padding: 8px;">
			<!-- 왼쪽 카드 - 6 -->
			<div class="card col-7 overflow-scroll" style="padding: 8px; margin-bottom: 0">
				<div class="d-flex flex-row align-item-center">
					<div class="d-flex flex-row flex-grow-1">
						<div class="font-14 text-primary">
							<i class="bx bx-right-arrow"></i>
						</div>
						<div>
							과목별 세부과제 <span class="text-danger">( 성적입력할 과제를 더블클릭하세요 )</span>
						</div>
					</div>
					<div class="text-end" id="rowCnt01">총 0 건</div>
				</div>
				<div class="row">
					<div id="registerTraining-myContainer01">
						<div id="registerTraining-myGrid01"
							class="slick-container alpine-theme"></div>
					</div>
				</div>
			</div>
			<!-- 오른쪽 카드 - 4 -->
			<div class="card col-5 overflow-scroll d-flex flex-column" style="padding: 8px; margin-bottom: 0">
				<div class="d-flex flex-column align-item-center mb-2 gap-2">
					<div class="d-flex flex-row align-item-center">
						<div class="d-flex flex-row ">
							<div class="font-14 text-primary">
								<i class="bx bx-right-arrow"></i>
							</div>
							<div> 성적 입력대상 선택 </div>
						</div>
					</div>
					<div class="d-flex flex-row align-items-start">
						<table class="table table-bordered table-striped table-hover align-middle" style="max-width: 800px;">
							<tbody>
								<tr>
									<td class="table-light" style="width: 100px; background-color: #f8f9fa !important;box-shadow: none;">미입력</td>
									<td style="box-shadow:none">세부과제 성적이 입력되지 않은 상태</td>
									<td style="box-shadow:none"></td>
								</tr>
								<tr>
									<td class="table-light" style="width: 100px; background-color: #f8f9fa !important;">입력중</td>
									<td style="box-shadow:none">세부과제 성적이 1명이라도 입력된 상태</td>
									<td style="box-shadow:none"></td>
								</tr>
								<tr>
									<td class="table-light" style="width: 100px; background-color: #f8f9fa !important; box-shadow: none;">성적공개</td>
									<td style="box-shadow:none">세부과제 성적이 후보생에게 공개된 상태</td>
									<td style="box-shadow:none">수정, 제출취소 및 기간변경 가능</td>
								</tr>
								<tr>
									<td class="table-light" style="width: 100px; background-color: #f8f9fa !important;">최종제출</td>
									<td style="box-shadow:none">과목성적과 평가결과 제출완료된 상태</td>
									<td style="box-shadow:none">수정, 제출취소 및 기간변경 불가</td>
								</tr>
							</tbody>
						</table>
				    </div>
					<div class="row align-items-center">
						<div class="col-sm-12" id="graderegisterTraining-myContainer02">
							<div id="registerTraining-myGrid02"
								class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
	<script>	
		$(document).ready(function() {
					//---------------------------------------------------
			// 이벤트 핸들러
			//---------------------------------------------------
			$('#registerTraining').find("#s_year").on("change", function(e) {
			// 훈련명 select 설정
				$('#registerTraining').find('#s_hunryeonChasu').setCommonCodeList({
						url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
						,valueField  : 'chasu'
						,labelField  : 'hunryeonNm'
						,s_year      : $('#registerTraining').find("#s_year").val()
						,s_gwajeongGb: $('#registerTraining').find("#s_gwajeongGb").val()
				});
			});
	
			$('#registerTraining').find('#s_gwajeongGb').setCommonCodeList({
				daeCd  	 : 'DC010'
				,item02		 : "Y"
				,sayongYn 	 : "Y"
				,item03		 : "110"
				,callbackFunc : function() {
					//훈련명 조회
					$('#registerTraining').find('#s_hunryeonChasu').setCommonCodeList({
						url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
						,valueField  : 'chasu'
						,labelField  : 'hunryeonNm'
						,s_year      : $('#registerTraining').find("#s_year").val()
						,s_gwajeongGb: $('#registerTraining').find("#s_gwajeongGb").val()
					});
				}
			});
	
			$('#registerTraining').find("#s_year").on("change", function(e) {
				// 훈련명 select 설정
				$('#registerTraining').find('#s_hunryeonChasu').setCommonCodeList({
						url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
						,valueField  : 'chasu'
						,labelField  : 'hunryeonNm'
						,s_year      : $('#registerTraining').find("#s_year").val()
						,s_gwajeongGb: $('#registerTraining').find("#s_gwajeongGb").val()
				});
			});
	
			$('#registerTraining').find('#s_gwajeongGb').setCommonCodeList({
				daeCd  	 : 'DC010'
				,item02		 : "Y"
				,sayongYn 	 : "Y"
				,item03		 : "110"
				,callbackFunc : function() {
					//훈련명 조회
					$('#registerTraining').find('#s_hunryeonChasu').setCommonCodeList({
						url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
						,valueField  : 'chasu'
						,labelField  : 'hunryeonNm'
						,s_year      : $('#registerTraining').find("#s_year").val()
						,s_gwajeongGb: $('#registerTraining').find("#s_gwajeongGb").val()
					});
				}
			});
	
	
			// 조회
			$('#registerTraining').find("#btnSelect01").on("click", function() {
				registerTraining.selectList01();
			});
			$('#registerTraining').find("#btnSelect02").on("click", function() {
				registerTraining.selectList02();
			});
			$('#registerTraining').find("#btnSelect03").on("click", function() {
				registerTraining.selectList03();
			});
			function mergeFormatter(row, cell, value, columnDef, dataContext) {
			// 첫 번째 행이 아니고, 이전 행의 gwamokNm과 동일하면 빈 문자열 반환
				if (row > 0) {
					var prevItem = registerTraining.dataView01.getItem(row - 1);
					if (prevItem && prevItem.gwamokNm === value) {
						return "";
					}
				}
				// 첫 번째 행이거나 이전 행과 값이 다르면, 중앙 정렬하여 표시
				return '<div style="text-align:center; vertical-align:middle;">' + value + '</div>';
			}
			var registerTraining = {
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
					if (registerTraining.dataView01) registerTraining.dataView01.destroy();
					if (registerTraining.grid01) registerTraining.grid01.destroy();

					registerTraining.columns01 = [
						{ id: "no", name: "No.", field: "no", width: 40, cssClass: "text-center", resizable: false, sortable: false },
						{ id: "gwamokNm", name: "과목명", field: "gwamokNm", width: 150, cssClass: "", resizable: true, sortable: false, formatter: mergeFormatter },
						{ id: "gwajeNoNm", name: "세부과제", field: "gwajeNoNm", width: 250, cssClass: "", resizable: true, sortable: false },
						{ id: "panjeongMethod", name: "평가", field: "panjeongMethod", width: 80, cssClass: "text-center", resizable: true, sortable: false,
							formatter: function(row, cell, value, columnDef, dataContext) {
								if(value == "01") return "절대평가";
								else if(value == "02") return "상대평가";
								else return "";
							}
						},
						{ id: "baejeom", name: "점수", field: "baejeom", width: 60, cssClass: "text-center", resizable: true, sortable: false }
					];

					// 컬럼 너비 합계 계산
					var totalWidth = registerTraining.columns01.reduce(function(acc, col) {
						return acc + (col.width || 0) +2;
					}, 0);

					// 그리드 옵션 수정
					registerTraining.options01.forceFitColumns = false;  // 컬럼 너비 고정

					// 컨테이너와 그리드 스타일 설정
					var gridContainer = $("#registerTraining-myGrid01");
					var parentContainer = $("#registerTraining-myContainer01");
					
					// 컨테이너 스타일 설정
					parentContainer.css({
						"width": totalWidth + "px",
						"min-width": totalWidth + "px",
						"max-width": totalWidth + "px",
						"overflow": "hidden"
					});
					
					gridContainer.css({
						"width": totalWidth + "px",
						"min-width": totalWidth + "px",
						"max-width": totalWidth + "px"
					});

					// Grid 초기화
					registerTraining.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
					registerTraining.grid01 = new Slick.Grid(
						gridContainer[0], 
						registerTraining.dataView01, 
						registerTraining.columns01, 
						registerTraining.options01
					);

					registerTraining.grid01.setSelectionModel(new Slick.RowSelectionModel());

					// Resizer 플러그인 설정
					registerTraining.resizer01 = new Slick.Plugins.Resizer({
						container: '#registerTraining-myContainer01',
						rightPadding: 0,
						bottomPadding: 30,
						minHeight: 180,
						minWidth: totalWidth,
						maxWidth: totalWidth
					});
					registerTraining.grid01.registerPlugin(registerTraining.resizer01);

					// 총 건수 초기화
					$('#registerTraining').find('#rowCnt01').text("총 0 건");

					// 이벤트 핸들러는 기존 코드 유지
					registerTraining.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
						registerTraining.grid01.updateRowCount();
						registerTraining.grid01.render();
						$('#registerTraining').find('#rowCnt01').text("총 " + args.itemCount + " 건");
					});

					registerTraining.dataView01.onRowsChanged.subscribe(function (e, args) {
						registerTraining.grid01.invalidateRows(args.rows);
						registerTraining.grid01.render();
					});

					registerTraining.grid01.onSort.subscribe(function (e, args) {
						var sortCol = args.sortCol.field;
						registerTraining.dataView01.sort(comparer, args.sortAsc);
					});

					registerTraining.grid01.onCellChange.subscribe(function (e, args) {
						if (args.item.stat == "R") registerTraining.dataView01.items[args.row].stat = "U";
					});

					registerTraining.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
						var item = registerTraining.dataView01.getItem(args.rows[0]);
					});

					registerTraining.grid01.onDblClick.subscribe(function (e, args) {
						var item = registerTraining.dataView01.getItem(args.rows[0]);
						if (item) {
							console.log(item);
						}
					});
				},
	
				initGridAll : function() {
					this.initGrid01();
					// registerTraining.initGrid02();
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
							$('#registerTraining').find("#s_userId").val(returnItem.userId);
							$('#registerTraining').find("#s_userNm").val(returnItem.userNm);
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
							$('#registerTraining').find("#s_gwamokCd").val(returnItem.gwamokCd);
							$('#registerTraining').find("#s_gwamokNm").val(returnItem.gwamokNm);
							closeModalPopup('searchSubjectModal');
						}
					});
				},
				selectList03 : function() {
					var ajaxOption = {
						url : contextRoot + "/assessment/assessment/standard/registerChecklist/selectSubjectList.do",
						data : {
							s_year: $('#registerTraining').find("#s_year").val(),
							s_gwajeongGb: $('#registerTraining').find("#s_gwajeongGb").val(),
							s_hunryeonChasu: $('#registerTraining').find("#s_hunryeonChasu").val(),
							adminYn: "${LoginUserVO.assessmentAdminYn}",
							userId: "${LoginUserVO.userId}"
						},
						success : function(responseData) {
							if (responseData && responseData.resultList) {
								var resultList = responseData.resultList;
								// 결과 데이터 처리
								// NYEONDO, GWAJEONG_GB, CHASU, GWAMOK_CD, GWAJE_CD, GWAJE_NO, 
								// GWAJE_NM, GWAJE_NO_NM, BAEJEOM, BIGO, GWAMOK_NM, PANJEONG_METHOD 사용 가능
								registerTraining.selectList03Callback(responseData, resultList);
							}
						}
					};
					ajaxRequest(ajaxOption);
				},
				// resultList 데이터에 맞춰 그리드 행을 추가하는 콜백 함수
				selectList03Callback : function(responseData, resultList) {
					// 그리드 초기화
					registerTraining.initGrid01();
					
					// 각 행에 필요한 값 추가 (stat, id, no, sort)
					for (var i = 0; i < resultList.length; i++){
						resultList[i].stat = "R";
						resultList[i].id = "id_" + i;
						resultList[i].no = i + 1;
						resultList[i].sort = resultList[i].sort ? resultList[i].sort + "" : "";
					}
					
					// DataView 업데이트
					registerTraining.dataView01.beginUpdate();
					registerTraining.dataView01.setItems(resultList);
					registerTraining.dataView01.endUpdate();
					
					// 그리드에 포커스 및 활성 셀 설정
					registerTraining.grid01.setFocus();
					registerTraining.grid01.invalidate();
					registerTraining.grid01.setActiveCell(0, 0);
				}
			}
		})
	</script>