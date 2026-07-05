clc
clear
close all

%==========================================================
% PROYECTO
%
% Modelación numérica del flujo vehicular para la
% optimización de tiempos semafóricos mediante
% el método de Euler en MATLAB
%
%==========================================================

%%=========================================================
% PARÁMETROS GENERALES
%%=========================================================

% Tiempo inicial
a = 0;

% Tiempo final
% (30 minutos = 1800 segundos)
b = 1800;

% Cantidad inicial de vehículos
y0 = 0;

% Número de pasos
%
% h=(1800-0)/1800=1 segundo
%
N = 1800;

%%=========================================================
% ESCENARIOS A ANALIZAR
%%=========================================================

% Tiempos de luz verde
verdes = [20 30 40 50];

% Demandas de tránsito
%
% Se convierten de veh/min a veh/s
%
lambdas = [10 18 22]/60;

% Nombre de cada escenario
nombres = {'Tráfico ligero',...
           'Tráfico medio',...
           'Tráfico intenso'};

%%=========================================================
% MATRIZ PARA GUARDAR RESULTADOS
%
% Columna 1 -> Demanda
% Columna 2 -> Tiempo verde
% Columna 3 -> Cola máxima
% Columna 4 -> Cola promedio
%%=========================================================

resultados=[];

%%=========================================================
% COMIENZO DE LAS SIMULACIONES
%%=========================================================

for j=1:length(lambdas)

    lambda=lambdas(j);

    % Crear una figura para cada nivel de demanda
    figure

    hold on

    for i=1:length(verdes)

        verde=verdes(i);

        %----------------------------------------------
        % Función que resolverá Euler
        %----------------------------------------------

        f=@(t,y) trafico(t,y,verde,lambda);

        %----------------------------------------------
        % Ejecutar el método de Euler
        %----------------------------------------------

        M=Euler(f,a,b,y0,N);

        %----------------------------------------------
        % Graficar resultados
        %----------------------------------------------

        plot(M(:,1)/60,...
             M(:,2),...
             'LineWidth',2)

        %----------------------------------------------
        % Indicadores
        %----------------------------------------------

        cola_max=max(M(:,2));

        cola_prom=mean(M(:,2));

        %----------------------------------------------
        % Guardar resultados
        %----------------------------------------------

        resultados=[resultados;
                    lambda*60,...
                    verde,...
                    cola_max,...
                    cola_prom];

    end

    %%-----------------------------------------------
    % Configuración del gráfico
    %%-----------------------------------------------

    grid on

    xlabel('Tiempo (min)','FontSize',11)

    ylabel('Vehículos en presa','FontSize',11)

    title(nombres{j},'FontSize',13)

    legend('20 s',...
           '30 s',...
           '40 s',...
           '50 s',...
           'Location','northwest')

end

%%=========================================================
% MOSTRAR TABLA DE RESULTADOS
%%=========================================================

T=array2table(resultados,...
'VariableNames',...
{'Llegada_veh_min',...
'Verde_s',...
'Presa_Maxima',...
'Presa_Promedio'});

disp(T)

%%=========================================================
% BUSCAR EL MEJOR ESCENARIO
%%=========================================================

[~,indice]=min(resultados(:,4));

mejor=resultados(indice,:);

fprintf('\n');
fprintf('=========================================\n');
fprintf('MEJOR ESCENARIO\n');
fprintf('=========================================\n');
fprintf('Demanda           : %.0f veh/min\n',mejor(1));
fprintf('Tiempo de verde   : %.0f s\n',mejor(2));
fprintf('Presa máxima       : %.2f vehículos\n',mejor(3));
fprintf('Presa promedio     : %.2f vehículos\n',mejor(4));
fprintf('=========================================\n');