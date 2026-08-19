enum ReviewEnums {
  reviewEnum;

  static Map<String, ReviewEnums> get fromJson => {
    'reviewEnum': ReviewEnums.reviewEnum,
  };

  static Map<ReviewEnums, String> get toJson => {
    ReviewEnums.reviewEnum: 'reviewEnum',
  };
}
