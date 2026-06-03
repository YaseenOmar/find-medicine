class PaginationModel {
  int? iTotalObjects;
  int? iItemsOnPage;
  int? iPerPage;
  int? iCurrentPage;
  int? iTotalPages;

  PaginationModel.fromJson(Map<String, dynamic> json) {
    iTotalObjects = json['i_total_objects'];
    iItemsOnPage = json['i_items_on_page'];
    iPerPage = json['i_per_page'];
    iCurrentPage = json['i_current_page'];
    iTotalPages = json['i_total_pages'];
  }
}
