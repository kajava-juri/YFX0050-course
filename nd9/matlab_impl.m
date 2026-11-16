g_rask = 9.814;
r_keha = 0.5;        % 50 cm
s_keha = pi*r_keha^2;
c_keha = 0.47;
v_keha = 4*pi*r_keha^3/3;
m_keha = 5;
p_atm  = 100400;
t_atm  = 280;
mu_atm = 29;
r_gaas = 8314;
v_tuul = -12.5;      % m/s

ro_atm_0 = p_atm*mu_atm/(r_gaas*t_atm);
p1 = 0.5*c_keha*s_keha/m_keha;
p2 = g_rask*v_keha/m_keha;
p3 = g_rask*mu_atm/(r_gaas*t_atm);

nt = 4000;

y0 = [0; 0; 10; 10];   % [x; y; vx; vy]

time = 0:0.01:100;

options = odeset('RelTol', 1e-6, 'AbsTol', 1e-6, 'Event',@mycheck);

[t, res] = ode45(@(t,y) func(t,y,p1,p2,p3,g_rask,ro_atm_0,v_tuul), time, y0, options);

plot(res(:,1), res(:,2))
legend("trajektoor")

function dy = func(t,y,p1,p2,p3,g_rask,ro_atm_0,v_tuul)
    dy = zeros(4,1);
    ro   = ro_atm_0*exp(-p3*y(2));
    v_atm  = y(3) - v_tuul;
    vabs = sqrt(v_atm^2 + y(4)^2);
    dy(1) = y(3);
    dy(2) = y(4);
    dy(3) = -p1*ro*vabs*v_atm;
    dy(4) = -g_rask - p1*ro*vabs*y(4) + ro*p2;
end

function [h,finish,dir]= mycheck(t,y)
    h = y(2);
    finish = 1;
    dir = 0;
end
