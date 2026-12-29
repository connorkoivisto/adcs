clc
% X-Axis Plant
Jx = 0.00917993666;
Gx = tf(1,[Jx, 0]);



% Y-Axis Plant
Jy = 0.02535158346;
Gy = tf(1,[Jy, 0]);



% Z-Axis Plant
Jz = 0.02537229399;
Gz = tf(1,[Jz, 0]);

figure('Name', "Initial Plant Bode Plots")
bode(Gx,Gy,Gz)
grid on
legend("X","Y","Z")

%From this plot the Y and Z axes exhibit nearly identical behavior


% X-Axis Controller
betabx = sqrt(10);
omegabx = 40;
betalx = sqrt(10);
omegalx = 40;
px = 80;

kgx = 1 / 2.7258;
kbx = tf([betabx, omegabx],[(sqrt(betabx^2+1)),0]);
klx = tf([betalx, omegalx],[1,betalx * omegalx]);
krx = tf(px, [1, px]);

kx = kgx * kbx * krz

% Y-Axis Controller
betaby = sqrt(10);
omegaby = 40;
betaly = sqrt(10);
omegaly = 40;
py = 80;

kgy = 1;
kby = tf([betaby, omegaby],[(sqrt(betaby^2+1)),0]);
kly = tf([betaly, omegaly],[1,betaly * omegaly]);
kry = tf(py, [1, py]);

ky = kgy * kby * krz

% Z-Axis Controller
betabz = sqrt(10);
omegabz = 40;
betalz = sqrt(10);
omegalz = 40;
pz = 80;

kgz = 1;
kbz = tf([betabz, omegabz],[(sqrt(betabz^2+1)),0]);
klz = tf([betalz, omegalz],[1,betalz * omegalz]);
krz = tf(pz, [1, pz]);

kz = kgz * kbz * krz

%L(s) and Bode Plots

Lx = kx * Gx;
Ly = ky * Gy;
Lz = kz * Gz;
figure('Name', 'L(s)')
bode(Lx,Ly,Lz)

legend("X","Y","Z")

% Highlight the magnitude at the selected frequency (rad/s)
% Highlight multiple frequencies on a Bode plot
highlightFreqs = [12.6491106407 20 40 80 126.491106407]; % rad/s
systems = {Lx,Ly,Lz};
labels = ["X","Y","Z"];

hMulti = bodeplot(Lx,Ly,Lz);
axMulti = getaxes(hMulti);
magAxMulti = axMulti(1);
hold(magAxMulti,'on')

for n = 1:numel(systems)
    magdB = 20*log10(squeeze(abs(freqresp(systems{n},highlightFreqs))));
    plot(magAxMulti,highlightFreqs,magdB,'o','MarkerSize',8, ...
        'LineWidth',1.5,'DisplayName',labels(n))
end
grid on
