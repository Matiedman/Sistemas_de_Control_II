%------- Caso de estudio 1: Sistema de dos variables de estado -------%
clc
close all;
clear all;

% Asignaciones de los parámetros del circuito
R = 1760;       % Ohmios
L = 0.4;        % Henrios
C = 8e-6;      % Faradios

% Matrices
A = [-R/L -1/L; 1/C 0];
b = [1/L; 0];
c = [R 0];

% Función de transferencias
den = [1 R/L 1/(L*C)];  % Denominador común s^2 + R/L s + 1/(L*C)

% Función de transferencia I(s)/Ve(s)
num_I = [1/L 0];
G_I = tf(num_I, den);
disp('Función de transferencia G_I(s) = I(s)/Ve(s): ');
G_I

% Función de transferencia Vc(s)/Ve(s)
num_Vc = [1/(L*C) 0];
G_Vc = tf(num_Vc, den);
disp('Función de transferencia G_Vc(s) = Vc(s)/Ve(s): ');
G_Vc

% Función de transferencia Vr(s)/Ve(s)
num_Vr = [R/L 0];
G_Vr = tf(num_Vr, den);
disp('Función de transferencia G_Vr(s) = Vr(s)/Ve(s): ');
G_Vr

%--SEÑAL DE ENTRADA--% (Onda cuadrada de ±12V a 50Hz)

t_final = 0.2;      % 200 ms para ver varios ciclos.
                    % A menor tiempo para ver detalles. Se puede cambiar. Obtener valores correctos. 
dt = 1e-5;          % Paso del tiempo.
t = 0: dt: t_final; % Vector de tiempo t de 0 a 200 ms. 
                    %t = comienzo:tamaño de paso/incremento:límite.
frec_cuadrada = 50; % 50Hz = periodo de 20mseg (10mseg c/ nivel).
periodo = 1/frec_cuadrada;
periodo_medio = periodo/2;
amplitud = 12;
Ve = amplitud*square(2*pi*frec_cuadrada*t); % genera la onda en +12V y -12V.
plot(t,Ve);           % Visualiza la señal de entrada.
axis([0 0.5 -15 15]); % Ajustar ejes para ver la señal.

%--SIMULACIÓN DE LAS FT--%
[Vr, t_sim] = lsim(G_Vr, Ve, t);    % Tensión en resistencia/salida.
[I, ~] = lsim(G_I, Ve, t);          % Corriente en bobina.
[Vc, ~] = lsim(G_Vc, Ve, t);        % Tensión en condensador. 

% VERIFICACIÓN (corriente calculada desde Vr)
 i_L = Vr / R;      % Debe ser igual a I. 

% Se grafican los primeros resultados
plot(t, i_L);
title('Corriente en la bobina');


%--Graficas--%
figure('Position', [50, 0, 1300, 760]);

% Gráfica 1: Salida V_r(t)
subplot(4,1,1);
plot(t, Vr, 'r', 'LineWidth', 1.5);
title('Salida V_r(t) = R·i_L(t)');
ylabel('Tensión [V]');
grid on;
xlim([0, 0.1]);

% Gráfica 2: Corriente i_L(t)
subplot(4,1,2);
plot(t, I, 'g', 'LineWidth', 1.5);
title('Corriente por la bobina I');
ylabel('Corriente [A]');
grid on;
xlim([0, 0.1]);

% Gráfica 3: Tensión en el condensador v_C(t)
subplot(4,1,3);
plot(t, Vc, 'm', 'LineWidth', 1.5);
title('Tensión en el condensador V_c(t)');
ylabel('Tensión (V)');
xlabel('Tiempo (s)');
grid on;
xlim([0, 0.1]);

% Gráfica 4: Entrada V_e(t)
subplot(4,1,4);
plot(t, Ve, 'b', 'LineWidth', 1.5);
title('Entrada V_e(t) - Onda cuadrada de ±12V, 50 Hz');
ylabel('Tensión [V]');
grid on; 
xlim([0, 0.1]);
ylim([-15, 15]);