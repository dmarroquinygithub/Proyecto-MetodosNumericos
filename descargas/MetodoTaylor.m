clc;
clear;
close all;

syms x

disp('          SERIE DE TAYLOR')
disp('Este programa permite ingresar una funcion')
disp('y calcular su aproximacion mediante Taylor.')


% Ingreso de datos por el usuario
funcionTexto = input('Ingrese la funcion f(x): ', 's');
f = str2sym(funcionTexto);

a = input('Ingrese el punto de expansion a: ');
n = input('Ingrese el orden del polinomio de Taylor: ');
h = input('Ingrese el valor de h: ');

% Calculo del punto a evaluar
xi_1 = a + h;

% Dominio para la grafica
dominio = [a xi_1];

if dominio(1) == dominio(2)
    dominio = [a-1 a+1];
end

% Calculo del polinomio de Taylor
T = taylor(f, x, 'ExpansionPoint', a, 'Order', n+1);

% Evaluacion de la funcion real y la aproximada
valorReal = subs(f, x, xi_1);
valorAproximado = subs(T, x, xi_1);

% Calculo de errores
Et = valorReal - valorAproximado;

if valorReal ~= 0
    Ep = abs(Et / valorReal) * 100;
else
    Ep = NaN;
end

% Mostrar resultados
fprintf(' RESULTADOS ')
fprintf('Funcion ingresada: %s\n', char(f))
fprintf('Punto de expansion a: %.4f\n', a)
fprintf('Orden del polinomio: %d\n', n)
fprintf('Valor de h: %.4f\n', h)
fprintf('Valor evaluado xi = a + h: %.4f\n', xi_1)
fprintf('Polinomio de Taylor: %s\n', char(T))
fprintf('Valor Real: %.6f\n', double(valorReal))
fprintf('Valor Aproximado: %.6f\n', double(valorAproximado))
fprintf('Error Verdadero: %.6f\n', double(Et))

if isnan(Ep)
    fprintf('Error Porcentual: No se puede calcular porque el valor real es cero\n')
else
    fprintf('Error Porcentual: %.4f%%\n', double(Ep))
end

% Grafica
figure;
fplot(f, dominio, 'LineWidth', 2)
hold on
fplot(T, dominio, '--', 'LineWidth', 2)

legend('Funcion real', 'Polinomio de Taylor')
title('Comparacion entre la Funcion Real y la Serie de Taylor')
xlabel('x')
ylabel('f(x)')
grid on