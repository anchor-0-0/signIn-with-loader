import 'package:equatable/equatable.dart';

class AccountSettings extends Equatable {
  const AccountSettings({
    this.twoFactorEnabled = false,
    this.notificationsEnabled = true,
    this.publicProfile = true,
  });

  final bool twoFactorEnabled;
  final bool notificationsEnabled;
  final bool publicProfile;

  AccountSettings copyWith({
    bool? twoFactorEnabled,
    bool? notificationsEnabled,
    bool? publicProfile,
  }) {
    return AccountSettings(
      twoFactorEnabled: twoFactorEnabled ?? this.twoFactorEnabled,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      publicProfile: publicProfile ?? this.publicProfile,
    );
  }

  @override
  List<Object?> get props => [
    twoFactorEnabled,
    notificationsEnabled,
    publicProfile,
  ];
}
