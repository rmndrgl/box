import 'package:material_ui/material_ui.dart';

import 'package:box/core/authentication/biometric_authentication.dart';

import 'package:box/views/home.dart';

class AuthGateView extends StatefulWidget {
	const AuthGateView({super.key});

	@override
	State<AuthGateView> createState() => AuthGateViewState();
}

class AuthGateViewState extends State<AuthGateView> {
	final BiometricAuthService authenticationService = BiometricAuthService();
	bool isAuthenticating                  = false;
	String statusMessage                   = 'Desbloquea para continuar';

	@override
	void initState() {
		super.initState();
		WidgetsBinding.instance.addPostFrameCallback((_) {
				triggerAuthentication();
		});
	}

	Future<void> triggerAuthentication() async {
		if(isAuthenticating) return;

		setState(() {
			isAuthenticating = true;
			statusMessage = 'Verificando identidad...';
		});

		final bool isAuthenticated = await authenticationService.authenticate();

		if(!mounted) return;

		setState(() {
			isAuthenticating = false;
		});

		if(isAuthenticated) {
			Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const Home()),);
		} else {
			setState(() {
				statusMessage = 'No se pudo verificar tu identidad';
			});
		}
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			body: SafeArea(
				child: Center(
					child: Padding(
						padding: const EdgeInsets.symmetric(horizontal: 32.0),
						child: Column(
							mainAxisAlignment: MainAxisAlignment.center,
							children: [
								Icon(
									Icons.lock_outline_rounded,
									size: 80,
									color: Theme.of(context).colorScheme.primary,
								),
								const SizedBox(height: 24),
								const Text(
									'Acceso Protegido',
									style: TextStyle(
										fontSize: 24,
										fontWeight: FontWeight.bold,
									),
								),
								const SizedBox(height: 12),
								Text(
									statusMessage,
									textAlign: TextAlign.center,
									style: TextStyle(
										fontSize: 16,
										color: Colors.grey[600],
									),
								),
								const SizedBox(height: 36),
								if(isAuthenticating)
									const CircularProgressIndicator()
								else
									FilledButton.icon(
										onPressed: triggerAuthentication,
										icon: const Icon(Icons.fingerprint),
										label: const Text('Desbloquear aplicación'),
										style: FilledButton.styleFrom(
											padding: const EdgeInsets.symmetric(
												horizontal: 24,
												vertical: 14,
											),
										),
									),
							],
						),
					),
				),
			),
		);
	}
}
