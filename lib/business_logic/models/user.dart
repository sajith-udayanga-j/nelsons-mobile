class UserData {
  final String userName;
  final String code;
  final String cluster;
  final String branch;
  final String? opCode;
  final String? opName;
  final String? macAddress;

  UserData({
    required this.userName,
    required this.code,
    required this.cluster,
    required this.branch,
    this.opCode,
    this.opName,
    this.macAddress,
  });

  UserData copyWith({
    String? userName,
    String? code,
    String? cluster,
    String? branch,
    String? opCode,
    String? opName,
    String? macAddress,
  }) {
    return UserData(
      userName: userName ?? this.userName,
      code: code ?? this.code,
      cluster: cluster ?? this.cluster,
      branch: branch ?? this.branch,
      opCode: opCode ?? this.opCode,
      opName: opName ?? this.opName,
      macAddress: macAddress ?? this.macAddress,
    );
  }
}
