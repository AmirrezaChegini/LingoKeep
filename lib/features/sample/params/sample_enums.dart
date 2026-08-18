enum SampleEnums {
  sampleEnum;

  static Map<String, SampleEnums> get fromJson => {
    'sampleEnum': SampleEnums.sampleEnum,
  };

  static Map<SampleEnums, String> get toJson => {
    SampleEnums.sampleEnum: 'sampleEnum',
  };
}
