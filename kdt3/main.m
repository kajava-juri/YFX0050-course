clear % puhastada eelnevad muutujate deklaratsioonid
clf % puhastada kõik joonised/graafikud

% mudeli parameetrid
L = 1.0; % pendli pikkus [m]
m = 0.1; % mass [kg] 100 g
g = 9.814; % gravitatsiooni kiirenduse konstant [m/s^2]
omega0 = sqrt(g/L); % omega0^2 = g/L

% algväärtused
alpha0 = 45*pi/180; % algnurk teisendatud radiaanidesse
w0 = 0; % esialgne nurkkiirus [rad/s]
r0 = [alpha0; w0]; % mudeli oleku vektor [alpha; omega]

% liikumise arvutamine
options = odeset('RelTol',1e-8,'AbsTol',1e-8,'MaxStep',0.01); % lahenduse täpsuse sätted
[t,r] = ode45(@(t,r) func(t,r,omega0), [0,10], r0, options); % integreerida t=0 kuni t=10 s
alpha = r(:,1); % hetke nurga väärtus [rad]
w = r(:,2); % hetk nurkkiirus omega(t) [rad/s]

% energia arvutamine
Ekin = 0.5*m*L^2*w.^2; % kineetiline energia: (1/2)*m*L^2*omega^2
Epot = m*g*L*(1 - cos(alpha)); % potentsiaalne energia: m*g*h, where h = L*(1-cos(alpha))
Etot = Ekin + Epot; % total mechanical energy

% graafikud
% kolm vertikaalset graafikut
subplot(3,1,1); % esimene graafik veergus
plot(t, alpha*180/pi); % kuva nurga väärtus kraadides
grid on;
xlabel('t [s]'); ylabel('\alpha [deg]');% nurga graafiku sildid
title('Nurk \alpha(t)'); % nurga graafiku pealkiri

subplot(3,1,2); % teine graafik
plot(t, w); % kuva nurgakiirus
grid on;
xlabel('t [s]'); ylabel('\omega [rad/s]'); % nurgakiiruse graafik
title('Nurkkiirendus \omega(t)'); % nurgakiiruse graafiku pealkiri

subplot(3,1,3); % kolmas graafik
hold on; % hoida mitu joonist avatuna
plot(t, Ekin); % kineetiline energia joonis
plot(t, Epot); % potentsiaalne energia joonis
plot(t, Etot); % kogu energia joonis
grid on;
xlabel('t [s]'); ylabel('E [J]'); % telgede sildid
legend('E_{kin}','E_{pot}','E_{kogu}');% telgede legend
title('Energiad'); % graafikute pealkiri

% Esimese järgu diferentsiaalvõrrandi süsteemi arvutamine
function dr = func(t,r,omega0)
dr = zeros(2,1); % kahe muutuja vektor
dr(1) = r(2); % kiiruse väärtus võetud otse nurkkiirusest omega(t)
dr(2) = -omega0^2*sin(r(1)); % kiirendus tuletatud võrrandist: alpha''(t) = -(g/L)*sin(alpha(t))
end