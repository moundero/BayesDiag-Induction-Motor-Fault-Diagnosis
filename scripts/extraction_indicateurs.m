%% Extraction des indicateurs en regime permanent
clear; clc;

% 1. Chargement du fichier data_surcharge.mat (Normal avant 0.5s, Surcharge apres 0.5s)
d_sur = load('../data/data_surcharge.mat');

% --- Etat Normal (0.25 s <= t <= 0.45 s) ---
idx_norm = (d_sur.Wm.Time >= 0.25) & (d_sur.Wm.Time <= 0.45);
Wm_norm = mean(d_sur.Wm.Data(idx_norm));
Ia_n = sqrt(mean(d_sur.Is_abc.Data(idx_norm, 1).^2));
Ib_n = sqrt(mean(d_sur.Is_abc.Data(idx_norm, 2).^2));
Ic_n = sqrt(mean(d_sur.Is_abc.Data(idx_norm, 3).^2));
I_rms_norm = mean([Ia_n, Ib_n, Ic_n]);
Deseq_norm = ((max([Ia_n, Ib_n, Ic_n]) - min([Ia_n, Ib_n, Ic_n])) / I_rms_norm) * 100;

% --- Etat Surcharge mecanique (t >= 0.6 s) ---
idx_sur = d_sur.Wm.Time >= 0.6;
Wm_sur = mean(d_sur.Wm.Data(idx_sur));
Ia_s = sqrt(mean(d_sur.Is_abc.Data(idx_sur, 1).^2));
Ib_s = sqrt(mean(d_sur.Is_abc.Data(idx_sur, 2).^2));
Ic_s = sqrt(mean(d_sur.Is_abc.Data(idx_sur, 3).^2));
I_rms_sur = mean([Ia_s, Ib_s, Ic_s]);
Deseq_sur = ((max([Ia_s, Ib_s, Ic_s]) - min([Ia_s, Ib_s, Ic_s])) / I_rms_sur) * 100;

% 2. Chargement du fichier data_desequilibre.mat (t >= 0.6 s)
d_des = load('../data/data_desequilibre.mat');
idx_des = d_des.Wm.Time >= 0.6;
Wm_des = mean(d_des.Wm.Data(idx_des));
Ia_d = sqrt(mean(d_des.Is_abc.Data(idx_des, 1).^2));
Ib_d = sqrt(mean(d_des.Is_abc.Data(idx_des, 2).^2));
Ic_d = sqrt(mean(d_des.Is_abc.Data(idx_des, 3).^2));
I_rms_des = mean([Ia_d, Ib_d, Ic_d]);
Deseq_des = ((max([Ia_d, Ib_d, Ic_d]) - min([Ia_d, Ib_d, Ic_d])) / I_rms_des) * 100;

% 3. Affichage des resultats
fprintf('=== Normal ===\nWm = %.2f rad/s | I_rms = %.2f A | Deseq = %.2f %%\n\n', Wm_norm, I_rms_norm, Deseq_norm);
fprintf('=== Surcharge ===\nWm = %.2f rad/s | I_rms = %.2f A | Deseq = %.2f %%\n\n', Wm_sur, I_rms_sur, Deseq_sur);
fprintf('=== Desequilibre ===\nWm = %.2f rad/s | I_rms = %.2f A | Deseq = %.2f %%\n\n', Wm_des, I_rms_des, Deseq_des);