function [M] = Euler(f,a,b,y0,N)

%==========================================================
% MÉTODO DE EULER HACIA ADELANTE
%
% Resuelve una ecuación diferencial de la forma:
%
%           y' = f(t,y)
%
% utilizando el método de Euler hacia adelante.
%
% ENTRADAS
%
% f  -> función diferencial
% a  -> tiempo inicial
% b  -> tiempo final
% y0 -> condición inicial
% N  -> número de pasos
%
% SALIDA
%
% M(:,1) -> tiempo
% M(:,2) -> solución aproximada
%==========================================================

% Tamaño del paso
h = (b-a)/N;

% Matriz donde se almacenarán los resultados
M = zeros(N+1,2);

% Condición inicial
M(1,1)=a;
M(1,2)=y0;

%----------------------------------------------------------
% Aplicación del método de Euler
%----------------------------------------------------------

for i=1:N

    % Tiempo siguiente
    M(i+1,1)=a+i*h;

    % Fórmula de Euler
    M(i+1,2)=M(i,2)+h*f(M(i,1),M(i,2));

    % No puede haber una cantidad negativa de vehículos
    if M(i+1,2)<0
        M(i+1,2)=0;
    end

end

end