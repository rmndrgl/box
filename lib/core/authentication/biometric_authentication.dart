import 'package:material_ui/material_ui.dart';

import 'package:flutter/foundation.dart';

import 'package:local_auth/local_auth.dart';

class BiometricAuthService {
	final LocalAuthentication _auth = LocalAuthentication();

	Future<bool> isDeviceSupported() async {
		try {
			final bool canCheckBiometrics = await _auth.canCheckBiometrics;
			final bool isSupported        = await _auth.isDeviceSupported();
			return canCheckBiometrics || isSupported;
		} catch (e) {
			debugPrint('Error verificando soporte biométrico: $e');
			return false;
		}
	}

	Future<bool> authenticate() async {
		try {
			final bool supported = await isDeviceSupported();
			if(!supported) {
				return false;
			}

			return await _auth.authenticate(
				localizedReason: 'Verifica tu identidad para acceder a la aplicación',
				biometricOnly: false,
				persistAcrossBackgrounding: true,
			);
		} on LocalAuthException catch(e) {
			debugPrint('Error de autenticación local (${e.code}): ${e.description}');
			return false;
		} catch (e) {
			debugPrint('Error inesperado en autenticación: $e');
			return false;
		}
	}
}
