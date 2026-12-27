%% Diagnostic intelligent d'un moteur asynchrone par Reseau Bayesien Naif
clear; clc;

% 1. Etats possibles du moteur
etats = {'Normal', 'Surcharge mecanique', 'Desequilibre de tension'};

% 2. Probabilites a priori (equiprobables)
P_prior = [1/3, 1/3, 1/3];

% 3. Tables de probabilites conditionnelles (CPT)
% Lignes : [1: Normal, 2: Surcharge, 3: Desequilibre]
% Colonnes : [1: Normal, 2: Anormal]
CPT_W = [0.95, 0.05;   % Normal
         0.05, 0.95;   % Surcharge
         0.85, 0.15];  % Desequilibre

CPT_I = [0.95, 0.05;   % Normal
         0.05, 0.95;   % Surcharge
         0.80, 0.20];  % Desequilibre

CPT_D = [0.98, 0.02;   % Normal
         0.98, 0.02;   % Surcharge
         0.02, 0.98];  % Desequilibre

% 4. Tests sur les 3 scenarios extraits de Simulink : [Wm_moy, I_rms_moy, Taux_deseq]
tests = [155.99, 20.60,  0.04;   % Test 1 : Normal
         152.81, 22.86,  0.03;   % Test 2 : Surcharge
         155.77, 20.02, 74.18];  % Test 3 : Desequilibre

noms_tests = {'Test 1 (Normal)', 'Test 2 (Surcharge)', 'Test 3 (Desequilibre)'};
resultats_post = zeros(size(tests, 1), 3);

% 5. Inference Bayesienne
for t = 1:size(tests, 1)
    Wm_val = tests(t, 1);
    I_val  = tests(t, 2);
    D_val  = tests(t, 3);
    
    % Discretisation selon les seuils
    idx_W = 1; if Wm_val < 154.5, idx_W = 2; end
    idx_I = 1; if I_val  > 21.7,  idx_I = 2; end
    idx_D = 1; if D_val  > 10.0,  idx_D = 2; end
    
    % Theoreme de Bayes
    num = P_prior .* CPT_W(:, idx_W)' .* CPT_I(:, idx_I)' .* CPT_D(:, idx_D)';
    P_post = num / sum(num);
    resultats_post(t, :) = P_post * 100;
    
    [prob_max, idx_diag] = max(P_post);
    fprintf('========================================\n');
    fprintf('%s : Wm=%.2f | I=%.2f | D=%.2f%%\n', noms_tests{t}, Wm_val, I_val, D_val);
    fprintf('  P(Normal)       = %.2f %%\n', P_post(1)*100);
    fprintf('  P(Surcharge)    = %.2f %%\n', P_post(2)*100);
    fprintf('  P(Desequilibre) = %.2f %%\n', P_post(3)*100);
    fprintf('--> Diagnostic  : %s (%.2f %%)\n', etats{idx_diag}, prob_max*100);
end

% 6. Representation graphique (Bar Chart)
figure('Color', 'w');
bar(resultats_post);
grid on;
set(gca, 'XTickLabel', {'Test 1 : Normal', 'Test 2 : Surcharge', 'Test 3 : Desequilibre'});
ylabel('Probabilite a posteriori (%)', 'FontSize', 12, 'FontWeight', 'bold');
title('Resultats du diagnostic par Reseau Bayesien', 'FontSize', 13, 'FontWeight', 'bold');
legend('Normal', 'Surcharge mecanique', 'Desequilibre de tension', 'Location', 'northoutside', 'Orientation', 'horizontal');
ylim([0 110]);