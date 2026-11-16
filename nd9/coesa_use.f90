! gfortran ../lib/COESA.f90 ../nd5/srkf45.for coesa_use.f90 -o main

real y(4), yp(4),work(27),mu_atm,m_keha, a_tau, a_n, vabs, v_tuul
integer iwork(5)
common g_rask,ro_atm_0,p1,p2,p3,v_tuul
external f
open(10,file="dim2_tuul.dat")

pi=3.1415926536
g_rask=9.814
r_keha=0.5 ! 5 cm
s_keha=pi*r_keha**2
c_keha=0.47
v_keha=4.*pi*r_keha**3/3
m_keha=5.
ro_keha=m_keha/v_keha
p_atm=100400.
t_atm=280.
mu_atm=29.
r_gaas=8314.
v_tuul=-12.5 ! m/s

ro_atm_0=p_atm*mu_atm/(r_gaas*t_atm)
p1=g_rask*mu_atm/(r_gaas*t_atm)
p2=0.5*c_keha*s_keha/m_keha
p3=g_rask*v_keha/m_keha

neqn=4
iflag=1
nt=4000
dt=0.01
t=0.
tout=0.
relerr=1.e-6
abserr=1.e-6

y(1)=0.
y(2)=0.
y(3)=10.
y(4)=10.

do it=1,nt
tout=t+dt

call rkf45(f,neqn,y,t,tout,relerr,abserr,iflag,work,iwork)
if (iflag /= 2)then
iflag=2
endif
if (y(2) <0.) then
stop
endif

! calculate acceleration
call f(t,y,yp)

! tangential and normal acceleration
vabs=sqrt(y(3)**2+y(4)**2)
if (vabs > 1.e-6) then
  a_tau=(y(3)*yp(3)+y(4)*yp(4))/vabs
  a_n=abs(y(3)*yp(4)-y(4)*yp(3))/vabs
else
  a_tau=0.
  a_n=0.
endif

write (10,"(10F15.5)")tout,y,yp(3),yp(4),a_tau,a_n

enddo

stop
end

subroutine f(t,y,yp)
use COESA_module
real y(4), yp(4)
common g_rask,ro_atm_0,p1,p2,p3,v_tuul
yp(1)=y(3)
yp(2)=y(4)
! ro=ro_atm_0*exp(-p1*y(2))
ro=coesa_density(dble(y(2)))
vabs=sqrt((y(3) - v_tuul)**2+y(4)**2)
yp(3)=-p2*ro*vabs*(y(3) - v_tuul)
yp(4)=-g_rask-p2*ro*vabs*y(4)+ro*p3
return
end
