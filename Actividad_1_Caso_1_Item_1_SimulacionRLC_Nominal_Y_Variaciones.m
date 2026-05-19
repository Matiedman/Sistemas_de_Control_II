%------- ANÁLISIS DE SENSIBILIDAD DEL CIRCUITO RLC -------%
% MATLAB 2014
% Asignatura: Sistemas de Control II
% Descripción: Estudio del efecto de variaciones en R, L y C
% Entrada: Onda cuadrada de ±12V a 50Hz (cambia cada 10ms)

clc;
clear all;
close all;

%% 1. PARÁMETROS NOMINALES
R0 = 2200;      % Resistencia [Ohmios]
L0 = 0.5;       % Inductancia [Henrios]
C0 = 10e-6;     % Capacitancia [Faradios]

%% MATRICES
A = [-R0/L0 -1/L0; 1/C0 0];
b = [1/L0; 0];
c = [R0 0];
d = [0];

%% 2. PARÁMETROS DE SIMULACIÓN
t_final = 0.2;      % 200 ms para ver varios ciclos
dt = 1e-5;          % Paso de tiempo [s]
t = 0:dt:t_final;   % Vector de tiempo

% Entrada: onda cuadrada de ±12V a 50Hz
frec_cuadrada = 50;     % 50 Hz = período 20 ms
Ve = 12*square(2*pi*frec_cuadrada*t);

%% 3. SIMULACIÓN NOMINAL
% Denominador común
den_nom = [1 R0/L0 1/(L0*C0)];  % s^2 + R/L s + 1/(L*C)
%den_nom = [L0*C0, R0*C0, 1];

% Función de transferencia Vr(s)/Ve(s)
num_Vr_nom = [R0/L0 0];
G_Vr_nom = tf(num_Vr_nom, den_nom);

% Función de transferencia I(s)/Ve(s)
num_I_nom = [1/L0 0];
G_I_nom = tf(num_I_nom, den_nom);

% Función de transferencia Vc(s)/Ve(s)
num_Vc_nom = [1/(L0*C0) 0];
G_Vc_nom = tf(num_Vc_nom, den_nom);

% Simular
[Vr_nom, ~] = lsim(G_Vr_nom, Ve, t);
[I_nom, ~] = lsim(G_I_nom, Ve, t);
[Vc_nom, ~] = lsim(G_Vc_nom, Ve, t);

%% 4. ANÁLISIS DE SENSIBILIDAD INDIVIDUAL
% Variaciones a aplicar: -20%, -10%, 0%, +10%, +20%
variaciones = [-0.20, -0.10, 0, 0.10, 0.20];
colores = {'r--', 'b--', 'k-', 'g--', 'm--'};
leyendas_R = {'R-20%', 'R-10%', 'R nominal', 'R+10%', 'R+20%'};
leyendas_L = {'L-20%', 'L-10%', 'L nominal', 'L+10%', 'L+20%'};
leyendas_C = {'C-20%', 'C-10%', 'C nominal', 'C+10%', 'C+20%'};

%% 4.1 Variación de R (L y C fijos)
figure('Name', 'Sensibilidad a R', 'Position', [50, 500, 1200, 800]);

for i = 1:length(variaciones)
    R_var = R0 * (1 + variaciones(i));
    
    % Calcular FT con R variado
    den_R = [1, R_var/L0, 1/(L0*C0)];
    %den_R = [L0*C0, R_var*C0, 1];
    num_Vr_R = [R_var/L0, 0];
    %num_Vr_R = [R_var*C0, 0];
    G_Vr_R = tf(num_Vr_R, den_R);
    
    num_I_R = [1/L0, 0];
    %num_I_R = [C0, 0];
    G_I_R = tf(num_I_R, den_R);
    
    % Simular
    [Vr_R, ~] = lsim(G_Vr_R, Ve, t);
    [I_R, ~] = lsim(G_I_R, Ve, t);
    
    % Graficar Vr
    subplot(2,1,1);
    plot(t, Vr_R, colores{i}, 'LineWidth', 1.5); hold on;
    title('Efecto de variar R en V_r(t) (L y C fijos)');
    ylabel('Tensión V_r [V]');
    grid on;
    xlim([0, 0.1]);
    
    % Graficar I
    subplot(2,1,2);
    plot(t, I_R, colores{i}, 'LineWidth', 1.5); hold on;
    title('Efecto de variar R en i_L(t) (L y C fijos)');
    ylabel('Corriente i_L [A]');
    xlabel('Tiempo [s]');
    grid on;
    xlim([0, 0.1]);
end

subplot(2,1,1);
legend(leyendas_R, 'Location', 'best');
subplot(2,1,2);
legend(leyendas_R, 'Location', 'best');

%% 4.2 Variación de L (R y C fijos)
figure('Name', 'Sensibilidad a L', 'Position', [50, 500, 1200, 800]);

for i = 1:length(variaciones)
    L_var = L0 * (1 + variaciones(i));
    
    % Calcular FT con L variado
    den_L = [1, R0/L_var, 1/(L_var*C0)];
    %den_L = [L_var*C0, R0*C0, 1];
    num_Vr_L = [R0/L_var, 0];
    %num_Vr_L = [R0*C0, 0];
    G_Vr_L = tf(num_Vr_L, den_L);
    
    num_I_L = [1/L_var, 0];
    G_I_L = tf(num_I_L, den_L);
    
    % Simular
    [Vr_L, ~] = lsim(G_Vr_L, Ve, t);
    [I_L, ~] = lsim(G_I_L, Ve, t);
    
    % Graficar Vr
    subplot(2,1,1);
    plot(t, Vr_L, colores{i}, 'LineWidth', 1.5); hold on;
    title('Efecto de variar L en V_r(t) (R y C fijos)');
    ylabel('Tensión V_r [V]');
    grid on;
    xlim([0, 0.1]);
    
    % Graficar I
    subplot(2,1,2);
    plot(t, I_L, colores{i}, 'LineWidth', 1.5); hold on;
    title('Efecto de variar L en i_L(t) (R y C fijos)');
    ylabel('Corriente i_L [A]');
    xlabel('Tiempo [s]');
    grid on;
    xlim([0, 0.1]);
end

subplot(2,1,1);
legend(leyendas_L, 'Location', 'best');
subplot(2,1,2);
legend(leyendas_L, 'Location', 'best');

%% 4.3 Variación de C (R y L fijos)
figure('Name', 'Sensibilidad a C', 'Position', [50, 500, 1200, 800]);

for i = 1:length(variaciones)
    C_var = C0 * (1 + variaciones(i));
    
    % Calcular FT con C variado
    den_C = [1, R0/L0, 1/(L0*C_var)];
    %den_C = [L0*C_var, R0*C_var, 1];
    num_Vr_C = [1/(L0*C_var), 0];
    %num_Vr_C = [R0*C_var, 0];
    G_Vr_C = tf(num_Vr_C, den_C);
    
    num_Vc_C = [1/(L0*C_var), 0];
    G_Vc_C = tf(num_Vc_C, den_C);
    
    % Simular
    [Vr_C, ~] = lsim(G_Vr_C, Ve, t);
    [Vc_C, ~] = lsim(G_Vc_C, Ve, t);
    
    % Graficar Vr
    subplot(2,1,1);
    plot(t, Vr_C, colores{i}, 'LineWidth', 1.5); hold on;
    title('Efecto de variar C en V_r(t) (R y L fijos)');
    ylabel('Tensión V_r [V]');
    grid on;
    xlim([0, 0.1]);
    
    % Graficar Vc
    subplot(2,1,2);
    plot(t, Vc_C, colores{i}, 'LineWidth', 1.5); hold on;
    title('Efecto de variar C en V_c(t) (R y L fijos)');
    ylabel('Tensión V_c [V]');
    xlabel('Tiempo [s]');
    grid on;
    xlim([0, 0.1]);
end

subplot(2,1,1);
legend(leyendas_C, 'Location', 'best');
subplot(2,1,2);
legend(leyendas_C, 'Location', 'best');

%% 5. ANÁLISIS COMBINADO (variar todos los parámetros simultáneamente)
figure('Name', 'Variación combinada', 'Position', [50, 500, 1200, 800]);

% Caso 1: +10% en todos
R_10 = R0 * 1.10;
L_10 = L0 * 1.10;
C_10 = C0 * 1.10;
den_10 = [1 R_10/L_10 1/(L_10*C_10)];
% den_10 = [L_10*C_10, R_10*C_10, 1];
G_Vr_10 = tf([R_10/L_10, 0], den_10);
G_I_10 = tf([1/L_10, 0], den_10);
G_Vc_10 = tf([1/(L_10*C_10), 0], den_10);
[Vr_10, ~] = lsim(G_Vr_10, Ve, t);
[I_10, ~] = lsim(G_I_10, Ve, t);
[Vc_10, ~] = lsim(G_Vc_10, Ve, t);

% Caso 2: -10% en todos
R_10n = R0 * 0.90;
L_10n = L0 * 0.90;
C_10n = C0 * 0.90;
den_10n = [1 R_10n/L_10n 1/(L_10n*C_10n)];
%den_10n = [L_10n*C_10n, R_10n*C_10n, 1];
G_Vr_10n = tf([R_10n/L_10n, 0], den_10n);
G_I_10n = tf([1/L_10n, 0], den_10n);
G_Vc_10n = tf([1/(L_10n*C_10n), 0], den_10n);
[Vr_10n, ~] = lsim(G_Vr_10n, Ve, t);
[I_10n, ~] = lsim(G_I_10n, Ve, t);
[Vc_10n, ~] = lsim(G_Vc_10n, Ve, t);

% Caso 3: +20% en todos
R_20 = R0 * 1.20;
L_20 = L0 * 1.20;
C_20 = C0 * 1.20;
den_20 = [1 R_20/L_20 1/(L_20*C_20)];
%den_20 = [L_20*C_20, R_20*C_20, 1];
G_Vr_20 = tf([R_20/L_20, 0], den_20);
G_I_20 = tf([1/L_20, 0], den_20);
G_Vc_20 = tf([1/(L_20*C_20) ,0], den_20);
[Vr_20, ~] = lsim(G_Vr_20, Ve, t);
[I_20, ~] = lsim(G_I_20, Ve, t);
[Vc_20, ~] = lsim(G_Vc_20, Ve, t);

% Caso 4: -20% en todos
R_20n = R0 * 0.80;
L_20n = L0 * 0.80;
C_20n = C0 * 0.80;
den_20n = [1 R_20n/L_20n 1/(L_20n*C_20n)];
%den_20n = [L_20n*C_20n, R_20n*C_20n, 1];
G_Vr_20n = tf([R_20n/L_20n, 0], den_20n);
G_I_20n = tf([1/L_20n, 0], den_20n);
G_Vc_20n = tf([1/(L_20n*C_20n), 0], den_20n);
[Vr_20n, ~] = lsim(G_Vr_20n, Ve, t);
[I_20n, ~] = lsim(G_I_20n, Ve, t);
[Vc_20n, ~] = lsim(G_Vc_20n, Ve, t);

% Graficar resultados combinados
subplot(3,1,1);
plot(t, Vr_nom, 'k-', 'LineWidth', 2); hold on;
plot(t, Vr_10, 'g-', 'LineWidth', 1.5);
plot(t, Vr_10n, 'b-', 'LineWidth', 1.5);
plot(t, Vr_20, 'r-', 'LineWidth', 1.5);
plot(t, Vr_20n, 'm-', 'LineWidth', 1.5);
title('V_r(t) - Variación combinada de R, L y C');
ylabel('Tensión [V]');
legend('Nominal', '+10%', '-10%', '+20%', '-20%', 'Location', 'best');
grid on;
xlim([0, 0.1]);

subplot(3,1,2);
plot(t, I_nom, 'k-', 'LineWidth', 2); hold on;
plot(t, I_10, 'g-', 'LineWidth', 1.5);
plot(t, I_10n, 'b-', 'LineWidth', 1.5);
plot(t, I_20, 'r-', 'LineWidth', 1.5);
plot(t, I_20n, 'm-', 'LineWidth', 1.5);
title('i_L(t) - Variación combinada de R, L y C');
ylabel('Corriente [A]');
legend('Nominal', '+10%', '-10%', '+20%', '-20%', 'Location', 'best');
grid on;
xlim([0, 0.1]);

subplot(3,1,3);
plot(t, Vc_nom, 'k-', 'LineWidth', 2); hold on;
plot(t, Vc_10, 'g-', 'LineWidth', 1.5);
plot(t, Vc_10n, 'b-', 'LineWidth', 1.5);
plot(t, Vc_20, 'r-', 'LineWidth', 1.5);
plot(t, Vc_20n, 'm-', 'LineWidth', 1.5);
title('V_c(t) - Variación combinada de R, L y C');
ylabel('Tensión [V]');
xlabel('Tiempo [s]');
legend('Nominal', '+10%', '-10%', '+20%', '-20%', 'Location', 'best');
grid on;
xlim([0, 0.1]);

%% 6. CÁLCULO DE PARÁMETROS CARACTERÍSTICOS
fprintf('\n========== PARÁMETROS CARACTERÍSTICOS ==========\n');
fprintf('CASO NOMINAL:\n');
zeta_nom = (R0/2) * sqrt(C0/L0);
wn_nom = 1/sqrt(L0*C0);
fprintf('  zeta (amortiguamiento) = %.4f\n', zeta_nom);
fprintf('  w_n (frecuencia natural) = %.2f rad/s\n', wn_nom);
fprintf('  f_n = %.2f Hz\n', wn_nom/(2*pi));

fprintf('\nEFECTO DE VARIAR R (L y C fijos):\n');
for i = 1:length(variaciones)
    R_var = R0 * (1 + variaciones(i));
    zeta = (R_var/2) * sqrt(C0/L0);
    fprintf('  R = %.1f Ohmios -> zeta = %.4f\n', R_var, zeta);
end

fprintf('\nEFECTO DE VARIAR L (R y C fijos):\n');
for i = 1:length(variaciones)
    L_var = L0 * (1 + variaciones(i));
    zeta = (R0/2) * sqrt(C0/L_var);
    wn = 1/sqrt(L_var*C0);
    fprintf('  L = %.3f Henrios -> zeta = %.4f, w_n = %.2f rad/s\n', L_var, zeta, wn);
end

fprintf('\nEFECTO DE VARIAR C (R y L fijos):\n');
for i = 1:length(variaciones)
    C_var = C0 * (1 + variaciones(i));
    zeta = (R0/2) * sqrt(C_var/L0);
    wn = 1/sqrt(L0*C_var);
    fprintf('  C = %.2e Faradios -> zeta = %.4f, w_n = %.2f rad/s\n', C_var, zeta, wn);
end

%% 7. CONCLUSIÓN
fprintf('\n========== CONCLUSIONES ==========\n');
if zeta_nom > 1
    fprintf('• Sistema SOBREAMORTIGUADO (zeta = %.4f > 1)\n', zeta_nom);
elseif abs(zeta_nom - 1) < 0.001
    fprintf('• Sistema CRÍTICAMENTE AMORTIGUADO (zeta = 1)\n');
else
    fprintf('• Sistema SUBAMORTIGUADO (zeta = %.4f < 1)\n', zeta_nom);
end

% Determinar parámetro más sensible
sensibilidad_R = abs((zeta_nom - (R0*1.1/2)*sqrt(C0/L0))/zeta_nom);
sensibilidad_L = abs((zeta_nom - (R0/2)*sqrt(C0/(L0*1.1)))/zeta_nom);
sensibilidad_C = abs((zeta_nom - (R0/2)*sqrt((C0*1.1)/L0))/zeta_nom);

[~, idx_max] = max([sensibilidad_R, sensibilidad_L, sensibilidad_C]);
parametros = {'R', 'L', 'C'};
fprintf('\n• El parámetro más sensible (con +10%%) es: %s\n', parametros{idx_max});

fprintf('\n--- INTERPRETACIÓN DE RESULTADOS ---\n');
fprintf('• Aumentar R -> Aumenta zeta -> Sistema más amortiguado\n');
fprintf('• Aumentar L -> Disminuye zeta y w_n -> Respuesta más lenta\n');
fprintf('• Aumentar C -> Disminuye zeta y w_n -> Mayor tensión en C\n');