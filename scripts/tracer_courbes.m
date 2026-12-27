%% Trace des courbes de simulation (Format Timeseries)
% Ce script trace la vitesse rotorique, le couple electromagnetique
% et les courants statoriques a partir des donnees exportees de Simulink.

figure('Color', 'w');
plot(Wm.Time, Wm.Data, 'LineWidth', 1.2); grid on;
xlabel('Temps (s)'); ylabel('Vitesse wm (rad/s)');
title('Vitesse rotorique');

figure('Color', 'w');
plot(Te.Time, Te.Data, 'LineWidth', 1.2); grid on;
xlabel('Temps (s)'); ylabel('Couple Te (N.m)');
title('Couple electromagnetique');

figure('Color', 'w');
plot(Is_abc.Time, Is_abc.Data, 'LineWidth', 1.0); grid on;
xlabel('Temps (s)'); ylabel('Courant (A)');
title('Courants statoriques');
legend('isa', 'isb', 'isc');