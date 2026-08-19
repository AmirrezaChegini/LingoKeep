enum MasterEnums {
  masterEnum;

  static Map<String, MasterEnums> get fromJson => {
    'masterEnum': MasterEnums.masterEnum,
  };

  static Map<MasterEnums, String> get toJson => {
    MasterEnums.masterEnum: 'masterEnum',
  };
}
