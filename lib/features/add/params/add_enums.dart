enum AddEnums {
  addEnum;

  static Map<String, AddEnums> get fromJson => {
    'addEnum': AddEnums.addEnum,
  };

  static Map<AddEnums, String> get toJson => {
    AddEnums.addEnum: 'addEnum',
  };
}
