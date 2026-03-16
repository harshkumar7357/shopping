class Usewidget {
  static const String baseUrl = "https://quickmed.technoderivation.com/elite-wear-app/api";
  static const String adminLogin = "$baseUrl/admin/login";   //post method
  static const String adminLogout = "$baseUrl/admin/logout";  //post method

  static const String adminProfile = "$baseUrl/admin/profile";   // get method

  static const String adminCategories = "$baseUrl/admin/categories";   // get method
  static const String adminAddCategories = "$baseUrl/admin/categories";   // post method
  static const String adminAddSingleCategory = "$baseUrl/admin/categories/{id}";   // get method
  static const String adminUpdateCategory = "$baseUrl/admin/categories/{id}";   // put method
  static const String adminDeleteCategory = "$baseUrl/admin/categories/{id}";   // delete method
  static const String adminActiveCategories = "$baseUrl/admin/categories/active";   // get method
  static const String adminToggleCategories = "$baseUrl/admin/categories/{id}/toggle-status";   // patch method

  static const String adminSubCategories = "$baseUrl/admin/subcategories";   // get method
  static const String AdminAddSubCategories = "$baseUrl/admin/subcategories";   // post method
  static const String adminAddSingleSubCategory = "$baseUrl/admin/subcategories/{id}";   // get method
  static const String adminUpdateSubCategory = "$baseUrl/admin/subcategories/{id}";  //put method
  static const String adminDeleteSubCategory = "$baseUrl/admin/subcategories/{id}";   //delete method
  static const String adminActiveSubCategories = "$baseUrl/admin/subcategories/active";  //get method
  static const String adminCategorySubCategories = "$baseUrl/admin/subcategories/category/{categoryId}";  //get method
  static const String adminToggleSubCategory = "$baseUrl/admin/subcategories/{id}/toggle-status";  //patch method
  // static const String ImageManagement = "$baseUrl/images/upload-category";  //post method
  // static const String deleteCategoryImage = "$baseUrl/images/delete-category";  //delete method
  // static const String imageInfo = "$baseUrl/images/info?image_path={path}";  //get method
  // static const String listCategoryImage = "$baseUrl/images/list-categories";  //get method
  // static const String publicImageAccess = "$baseUrl/images/categories/{filename}";   //get method

  static const String sizes = "$baseUrl/sizes";  // get method
  static const String createSizes = "$baseUrl/sizes";   // post method
  static const String singleSizes = "$baseUrl/sizes/{id}";  // get method
  static const String updateSizes = "$baseUrl/sizes/{id}";  // put method
  static const String deleteSizes = "$baseUrl/sizes/{id}";   // delete method


  static const String color = "$baseUrl/colors";   // get method
  static const String createColor = "$baseUrl/colors";  // post method
  static const String singleColor = "$baseUrl/colors/{id}";  // get method
  static const String updateColor = "$baseUrl/colors/{id}";  // put method
  static const String deleteColor = "$baseUrl/colors/{id}";   // delete method


}