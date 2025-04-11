<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<link rel="stylesheet" href="${contextRoot}/resources/ncoa/css/sidebar.css" />
	<div class="sidebarWrap" data-simplebar="true">
		<%-- <div class="sidebar-header">
			<div>
				<img src="${contextRoot}/assets/images/nco_logo.png" class="logo-icon" alt="logo icon">
			</div>
			<div style="text-align: center;">
				<h4 class="logo-text">육군부사관학교</h4>
				<h4 class="logo-text-small">교육정보종합시스템</h4>
			</div>
			<div class="toggle-icon ms-auto">
				<i class='bx bx-arrow-back'></i>
			</div>
	</div> --%>
	<!--navigation-->
	<ul class="metismenu" id="menu">
		<div class="myMenuBtn">
			<%-- <table style="width:230px;table-layout:fixed;">
				<tr>
					<td style="height:27px;">
						<div style="width:100%;padding:0px 0px;">
							<input id="btnAdd_myMenu" type="button"
								style="cursor: pointer; width: 100%; height: 27px; padding: 0px; text-align: center; background: url('${contextRoot}/resources/ncoa/images/btn_left_01.jpg') center no-repeat;"
								onclick="">
						</div>
					</td>
					<td style="height:27px;">
						<div style="width:100%;padding:0px 0px;">
							<input id="btnOpen_myMenu" type="button"
								style="cursor: pointer; width: 100%; height: 27px; padding: 0px; text-align: center; background: url('${contextRoot}/resources/ncoa/images/btn_left_02.jpg') center no-repeat;"
								onclick="">
						</div>
					</td>
				</tr>
				</table> --%>
				<button>시스템장애</button>
				<button>개인정보 변경</button>
				<button>마이메뉴추가</button>
				<button>마이메뉴보기</button>
		</div>
		<div id="menuGrid" class="slick-container" style="width: 100%; height: calc(100vh - 60px - 30px - 20px);"></div>
	</ul>
	<!--end navigation-->
	</div>

	<script>
		$(document).ready(function () {
		});

		//==================================================
		// 전역변수
		//==================================================
		var gFavorite = "N";   // 즐겨찾기 메뉴 여부
		var gMenuNm1 = "";      // 대분류
		var gMenuNm2 = "";      // 중분류

		// Left Menu 가져오기
		function selectMenuLeft(eopmuCd, nm1, nm2) {
			gMenuNm1 = nm1;
			gMenuNm2 = nm2;
			var ajaxOption = {
				url: contextRoot + "/menu/selectMenuLeft.do",
				data: {
					favorite: gFavorite,
					eopmuCd: eopmuCd,
					userId: "${LoginUserVO.userId}",
					userGb: "${LoginUserVO.userGb}",
				},
				showsLoadingImage: false,
				success: selectMenuLeftCallback
			};
			ajaxRequest(ajaxOption);
		}
		// Left Menu 가져오기 Callback
		function selectMenuLeftCallback(responseData, resultList) {
			data = resultList;
			dataView.beginUpdate();
			dataView.setItems(data);
			dataView.setFilter(myFilter);
			dataView.endUpdate();

			grid.invalidate();
		}

		function requiredFieldValidator(value) {
			if (value == null || value == undefined || !value.length) {
				return { valid: false, msg: "This is a required field" };
			} else {
				return { valid: true, msg: null };
			}
		}

		var TaskNameFormatter = function (row, cell, value, columnDef, dataContext) {
			if (value == null || value == undefined || dataContext === undefined) { return ""; }
			value = value.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");
			var spacer = "<span class='spanafter' style='" + (15 * (dataContext["menuLevel"] - 1)) + "px'></span>";
			var idx = dataView.getIdxById(dataContext.id);

			// Wrap value in span with bg-danger if parent is -1
			var formattedValue = dataContext.parent === -1 ?
				"<span class='spanParentClass'>" + value + "</span>" : value;

			if (data[idx + 1] && data[idx + 1].menuLevel > data[idx].menuLevel) {
				if (dataContext._collapsed) {
					// return spacer + formattedValue + " <span class='toggleMenu sgi sgi-plus-box-outline'></span>";
					return spacer + formattedValue + `<img class="toggleMenu" src="${contextRoot}/resources/ncoa/images/arrowUp.svg" alt="탭메뉴">`;

				} else {
					return spacer + formattedValue + `<img class="toggleMenu" src="${contextRoot}/resources/ncoa/images/arrowDown.svg" alt="탭메뉴">`;
				}
			} else {
				return spacer + formattedValue + " <span class='toggleMenu'></span>";
			}
		};

		var dataView;
		var grid;
		var data = [];
		var columns = [
			{
				id: "title",
				name: "Title",
				field: "title",
				width: 300,
				cssClass: "cell-title",
				formatter: TaskNameFormatter,
				editor: Slick.Editors.Text,
				validator: requiredFieldValidator,
			}
		];

		var options = {
			enableCellNavigation: false,
			forceFitColumns: true,
		};

		var percentCompleteThreshold = 0;
		var searchString = "";

		function myFilter(item) {
			if (item["percentComplete"] < percentCompleteThreshold) {
				return false;
			}

			if (searchString != "" && item["title"].indexOf(searchString) == -1) {
				return false;
			}

			if (typeof item.parent != -1) {
				var parent = data[item.parent];

				while (parent) {
					if (parent._collapsed || (parent["percentComplete"] < percentCompleteThreshold) || (searchString != "" && parent["title"].indexOf(searchString) == -1)) {
						return false;
					}

					parent = data[parent.parent];
				}
			}

			return true;
		}

		function percentCompleteSort(a, b) {
			return a["percentComplete"] - b["percentComplete"];
		}

		// initialize the model
		dataView = new Slick.Data.DataView({ inlineFilters: true });
		dataView.beginUpdate();
		dataView.setItems(data);
		dataView.setFilter(myFilter);
		dataView.endUpdate();

		// initialize the grid
		grid = new Slick.Grid("#menuGrid", dataView, columns, options);

		grid.onClick.subscribe(function (e, args) {
			var item = dataView.getItem(args.row);
			if (e.getNativeEvent().target.classList.contains("toggleMenu")) {
				if (item) {
					if (!item._collapsed) {
						item._collapsed = true;
					} else {
						item._collapsed = false;
					}

					dataView.updateItem(item.id, item);
				}
				e.stopImmediatePropagation();
			} else {
				// menuPath 값 있으면 프로그램페이지 호출 함수 실행
				if (item.menuPath != "") callPage(item);
			}
		});

		dataView.onRowCountChanged.subscribe(function (e, args) {
			grid.updateRowCount();
			grid.render();
		});

		dataView.onRowsChanged.subscribe(function (e, args) {
			grid.invalidateRows(args.rows);
			grid.render();
		});

		function setRowHeightsByTabTitle() {
			$(".grid-canvas .slick-row").each(function () {
				if ($(this).find(".spanParentClass").closest(".tabTitle").length > 0) {
					$(this).css("height", "60px"); // tabTitle인 경우
				} else {
					$(this).css("height", "40px"); // 일반 row
				}
			});
		}

		function addDivAtcToParent() {
			$(".spanParentClass").each(function () {
				// 부모 요소에 divAtc 클래스를 추가
				$(this).parent().parent().addClass("tabTitle");
			});
		}

		grid.onRendered.subscribe(function () {
			addDivAtcToParent();          // tabTitle 클래스 지정
			setRowHeightsByTabTitle();    // 높이 설정
		});
		$(".grid-canvas").find(".slick-cell").remove();

		var gridOptions = grid.getOptions();
		gridOptions.rowHeight = 40;  // 원하는 높이 설정
		grid.setOptions(gridOptions);
		grid.render();
	</script>