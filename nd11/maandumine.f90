implicit none

real y(6),work(39),mu_atm,m_keha,m_maa,a(4), g_rask,c_keha,s_keha,v_keha, r_maa, &
     ro_atm_0,p1,p2,p3,r_gaas,t_atm,p_atm,v_tuul,pi,G, r_keha, gm, dt, t, tout, relerr, abserr, h, r

integer iwork(5), i,nt,neqn,iflag

common /maa/ G, m_maa, r_maa
common g_rask,ro_atm_0,p1,p2,p3,gm

external grask, f
open(20,file="maandumine.dat")
pi=3.1415926536
G=6.67408e-11
m_maa=5.97219e+24
m_keha=2800.
r_maa=6371. ! km

r_keha=2. ! m
c_keha=0.47
s_keha=pi*r_keha**2
v_keha=4.*pi*r_keha**3/3.

gm=G*m_maa*1.e-9

p_atm=101000.
mu_atm=29.
r_gaas=8314.
t_atm=300.
g_rask=9.814


ro_atm_0=p_atm*mu_atm/(r_gaas*t_atm)
p1=s_keha*c_keha*500./m_keha
p2=v_keha/m_keha
! p3=mu_atm*g_rask*1.e3/(r_gaas*t_atm)

call grask(g_rask,0., gm, r_maa)
print *, g_rask

neqn=6
iflag=1
nt=10000
dt=0.1
t=0.
tout=0.
relerr=1.e-6
abserr=1.e-6

do i=1,nt
    tout=t+dt
    call rkf45(f,neqn,y,t,tout,relerr,abserr,iflag,work,iwork)
    if (iflag /= 2)then
        iflag=2
    endif
    r = sqrt(y(1)**2 + y(2)**2 + y(3)**2)
    h = r - r_maa

    if(h < 0.) then
        print *, "ERROR h=", h, "<0"
        stop
    endif

    t=tout
end do

stop
end

subroutine grask(g_rask, h, gm, r_maa)
    implicit none
    real g_rask, h, gm, r_maa
    ! h ja r_maa km-des, gm km^3/s^2 -> tulemus km/s^2
    g_rask = gm / (r_maa + h)**2

    return
end

subroutine f(t,y,yp)
use COESA_module
implicit none
real t, y(6), yp(6)
real g_rask,ro_atm_0,p1,p2,p3,gm
real G,m_maa,r_maa
real r,h,ro,vabs
common g_rask,ro_atm_0,p1,p2,p3,gm
common /maa/ G, m_maa, r_maa

! y = (x, y, z, vx, vy, vz)   [km, km/s]
r=sqrt(y(1)**2 + y(2)**2 + y(3)**2)   ! kaugus Maa keskpunktist [km]
h = r - r_maa                          ! korgus [km]

! atmosfaari tihedus [kg/m^3], COESA tahab korgust meetrites (kuni 1000 km)
if (h*1000. < 1.e6) then
    ro=coesa_density(dble(h*1000.))
else
    ro=0.
endif

vabs=sqrt(y(4)**2 + y(5)**2 + y(6)**2)

! a = -GM/r^3 * r_vec  - p1*ro*|v|*v_vec  + p2*g(0)*ro * r_vec/r
!     gravitatsioon      takistus           Archimedes
yp(1)=y(4)
yp(2)=y(5)
yp(3)=y(6)

yp(4)=-gm*y(1)/r**3 - p1*ro*vabs*y(4) + p2*g_rask*ro*y(1)/r
yp(5)=-gm*y(2)/r**3 - p1*ro*vabs*y(5) + p2*g_rask*ro*y(2)/r
yp(6)=-gm*y(3)/r**3 - p1*ro*vabs*y(6) + p2*g_rask*ro*y(3)/r
return
end
