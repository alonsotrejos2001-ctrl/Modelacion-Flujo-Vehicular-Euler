function dN = trafico(t,N,verde,lambda)

%==========================================================
% MODELO DEL FLUJO VEHICULAR
%
% Modelo:
%
% dN/dt = lambda - mu(t)
%
% donde
%
% lambda = tasa de llegada
% mu      = tasa de salida
%
%==========================================================

%----------------------------------------------------------
% PARÁMETROS
%----------------------------------------------------------

% Capacidad de salida cuando el semáforo está en verde
mu_verde = 25/60;      % veh/s

% Duración total del ciclo semafórico
ciclo = 60;            % segundos

%----------------------------------------------------------
% ESTADO DEL SEMÁFORO
%----------------------------------------------------------

% mod indica en qué parte del ciclo se encuentra
% el semáforo.

if mod(t,ciclo) < verde

    % Luz verde
    mu = mu_verde;

else

    % Luz roja
    mu = 0;

end

%----------------------------------------------------------
% ECUACIÓN DIFERENCIAL
%----------------------------------------------------------

dN = lambda - mu;

end