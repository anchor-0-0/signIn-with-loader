import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sign_in_louder/features/account/domain/entities/account_settings.dart';

class AccountSettingsNotifier extends Notifier<AccountSettings> {
  @override
  AccountSettings build() => const AccountSettings();

  void setTwoFactor(bool value) {
    state = state.copyWith(twoFactorEnabled: value);
  }

  void setNotifications(bool value) {
    state = state.copyWith(notificationsEnabled: value);
  }

  void setPublicProfile(bool value) {
    state = state.copyWith(publicProfile: value);
  }
}

final accountSettingsProvider =
    NotifierProvider<AccountSettingsNotifier, AccountSettings>(
      AccountSettingsNotifier.new,
    );
