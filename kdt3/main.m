clear
clf

k=25.;m=1.;
alpha=0.5;
omega0=sqrt(k/m);
beta=alpha/(2.*m);
omega=sqrt(omega0^2-beta^2);

x0=1.;
v0=0.;

r0=[x0;v0];
options = odeset('RelTol',1e-8,'AbsTol',1e-8,'MaxStep',0.01);
[t,r]=ode45(@(t,r)func(t,r,omega0,beta),[0,10],r0,options);
hold on;
grid on;
plot(t,r(:,1))
function dx=func(t,x,omega0,beta)
    dx=zeros(2,1);
    dx(1)=x(2);
    dx(2)=-omega0^2*x(1)-2.*beta*x(2);
end