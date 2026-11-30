implicit none
real y(6),m_keha,m_maa,a(6),L,amax,g0
real t,tout,relerr,abserr,v0,alpha,c_keha,r_keha
real s_keha,gm,p1,p2,pi,h,h0,v_keha,g_rask,dt
real g_const,aabs,ro,r_maa,vabs,rabs
integer i,nt,neqn,iflag
! logical :: langevari = .false.
common gm,g_const,r_maa,m_maa,p1,p2
external func
open(20,file="maandumine.dat")
c_keha=0.47
r_keha=2.
m_keha=2314.3
v0=7.730
h0=91.5
alpha=1.0

pi=3.1415926536
g_const=6.67408e-11
m_maa=5.97219e+24
r_maa=6371.
s_keha=pi*r_keha**2
v_keha=4.*pi*r_keha**3/3
gm=g_const*m_maa*1.e-9
p1=s_keha*c_keha*500./m_keha
p2=v_keha*1.e-3/m_keha

! x, y, z, vx, vy, vz
y=(/r_maa+h0,0.,0.,-v0*sin(pi*alpha/180.),v0*cos(pi*alpha/180.),0./)

neqn=6
dt=1.
nt=200000
abserr=1.e-6
relerr=1.e-6
t=0
tout=0
iflag=1

call rask(g0,gm,0.,r_maa)
print *,"raskuse kiirendus Maa pinnal =",g0
print '("C*S/2*m =",f12.8)',c_keha*s_keha/(2.*m_keha)
      
!*******************************************    
do i=1,nt
tout=t+dt

call r4_rkf45(func,neqn,y,a,t,tout,relerr,abserr,iflag)

if(iflag.ne.2) then
iflag=2
endif

rabs=sqrt(y(1)**2+y(2)**2+y(3)**2)
h=rabs-r_maa
vabs=sqrt(y(4)**2+y(5)**2+y(6)**2)
aabs=sqrt(a(4)**2+a(5)**2+a(6)**2)

! if (h < 10.) then
!     r_keha = 10
!     s_keha = pi*r_keha**2
!     p1=s_keha*c_keha*500./m_keha
! endif

if(h.le.0.)then
L=asin(y(2)/rabs)*r_maa
print '("t =",9x,f15.5," sek"   &
/"korgus =",4x,f15.5," m"      &
/"kiirus =",4x,f15.5," m/s"     &
/"kiirendus = ",f15.5," m/s^2"  &
/"teepikus =",2x,f15.5," km")', &
tout,h*1000.,vabs*1000.,aabs*1000.,L
stop
endif

write(20, '(10f15.5)') tout,y,h,vabs*1000,aabs*1000

enddo
stop
end

subroutine func(t,y,dy)
use COESA_module
implicit none
real y(6),dy(6),gm,r_maa,p1,p2,rabs,vabs
real h,g_rask,m_maa,t,g_const,ro
common gm,g_const,r_maa,m_maa,p1,p2
rabs=sqrt(y(1)**2+y(2)**2+y(3)**2)
vabs=sqrt(y(4)**2+y(5)**2+y(6)**2)
h=rabs-r_maa
!****** COESA subroutine for air density calculation ******
ro=COESA_density(dble(h*1000.))
!**********************************************************
call rask(g_rask,gm,h,r_maa)
dy(1)=y(4)
dy(2)=y(5)
dy(3)=y(6)
dy(4)=-y(1)*gm/rabs**3-p1*ro*vabs*y(4)+p2*g_rask*ro*y(1)/rabs
dy(5)=-y(2)*gm/rabs**3-p1*ro*vabs*y(5)+p2*g_rask*ro*y(2)/rabs
dy(6)=-y(3)*gm/rabs**3-p1*ro*vabs*y(6)+p2*g_rask*ro*y(3)/rabs
return
end

subroutine rask(g_rask,gm,h,r_maa)
implicit none
real gm,r_maa,h,g_rask
g_rask=gm*1.e3/(r_maa+h)**2
return
end
