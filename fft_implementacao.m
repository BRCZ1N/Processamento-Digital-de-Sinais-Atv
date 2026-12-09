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

x = [82 44 62 79 92 74 18 41];
X  = fft_dit(x)
Xo = fft(x)

figure;
stem(0:7, abs(X), 'filled', 'LineWidth', 2); hold on;
plot(0:7, abs(Xo), 'o', 'MarkerSize', 10, 'LineWidth', 1.5);
xlabel('k'); ylabel('|X[k]|'); grid on;
legend('fft\_dit(x)', 'fft(x)');

% salva a figura na mesma pasta do script
pasta = fileparts(mfilename('fullpath'));
if isempty(pasta)
  pasta = pwd;   % se rodar fora de um arquivo, usa a pasta atual
end
arquivo = fullfile(pasta, 'espectro_fft.png');
print(arquivo, '-dpng', '-r200');
printf('Figura salva em: %s\n', arquivo);
