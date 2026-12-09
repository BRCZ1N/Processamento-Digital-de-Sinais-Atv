clear;
clc;

function X = fft_dit(x)
  N = length(x);
  if N == 1
    X = x;
    return;
  end
  E = fft_dit(x(1:2:end));   % amostras pares
  O = fft_dit(x(2:2:end));   % amostras impares
  k = 0:N/2-1;
  T = exp(-2j*pi*k/N) .* O;  % fatores de giro
  X = [E + T, E - T];        % borboletas
end

x = [1 2 3 4];
X  = fft_dit(x)
Xo = fft(x)

N = length(x);

% pasta onde as imagens serão salvas (a mesma do script)
pasta = fileparts(mfilename('fullpath'));
if isempty(pasta)
  pasta = pwd;   % se rodar fora de um arquivo, usa a pasta atual
end

% ===== Imagem 1: sinal de entrada x[n]
figure('Position', [100 100 400 280]);
h0 = stem(0:N-1, x, 'filled', 'LineWidth', 1.2);
set(h0, 'MarkerSize', 3);
xlim([-0.5, N-0.5]);
ylim([0, 1.15*max(x)]);
xticks(0:N-1);
xlabel('n'); ylabel('x[n]'); grid on; box off;
title('Sinal de entrada');
set(gca, 'FontSize', 10);

arquivo1 = fullfile(pasta, 'entrada_4pontos.png');
print(arquivo1, '-dpng', '-S400,280');
printf('Figura salva em: %s\n', arquivo1);

% ===== Imagem 2: espectro |X[k]|
figure('Position', [550 100 400 280]);
h1 = stem(0:N-1, abs(X), 'filled', 'LineWidth', 1.2); hold on;
set(h1, 'MarkerSize', 3);
h2 = plot(0:N-1, abs(Xo), 'o', 'LineWidth', 0.8);
set(h2, 'MarkerSize', 5);
xlim([-0.5, N-0.5]);
ylim([0, 1.15*max(abs(X))]);
xticks(0:N-1);
xlabel('k'); ylabel('|X[k]|'); grid on; box off;
title('Espectro');
legend('fft\_dit(x)', 'fft(x)', 'Location', 'northeast');
set(gca, 'FontSize', 10);

arquivo2 = fullfile(pasta, 'espectro_4pontos.png');
print(arquivo2, '-dpng', '-S400,280');
printf('Figura salva em: %s\n', arquivo2);
