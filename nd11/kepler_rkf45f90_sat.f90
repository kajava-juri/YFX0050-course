implicit none
real y(6),m_maa,m_keha,a(6),gm,r_maa,G,v1,h
real t,tout,relerr,abserr,dt,ekin,epot,etot,vabs,aabs,rabs
integer n,i,iflag,neqn
common gm
external func
open(10,file="kepler.dat")

relerr=1.e-6
abserr=1.e-6
m_maa=5.97219e+24
m_keha=2000.
r_maa=6371.
G=6.67408e-11
gm=G*m_maa*1.e-9
h=100.
y=(/r_maa+h,0.,0.,0.,8.5,0./)

rabs=sqrt(y(1)**2+y(2)**2+y(3)**2)
v1=sqrt(G*m_maa*1.e-3/rabs)
print *,"h=",h,"v1=",v1
n=1000
dt=50.
t=0.
tout=0.
iflag=1
neqn=6

do i=1,n
tout=t+dt
call r4_rkf45(func,neqn,y,a,t,tout,relerr,abserr,iflag)
if(iflag.ne.2)then
iflag=2
endif

rabs=sqrt(y(1)**2+y(2)**2+y(3)**2)
if (rabs <= r_maa) then
print *,"ERROR h=",rabs-r_maa,"<0"
stop
endif

vabs=sqrt(y(4)**2+y(5)**2+y(6)**2)
aabs=sqrt(a(4)**2+a(5)**2+a(6)**2)
ekin=0.5*m_keha*vabs*vabs*1.e6
epot=-G*m_keha*m_maa*1.e-3/rabs
etot=ekin+epot
write(10,'(100e20.10)') tout,y,a(4:6),rabs,vabs,aabs,ekin,epot,etot
enddo

stop
end

subroutine func(t,y,dy)
implicit none
real gm,y(6),dy(6),rabs,t
common gm
rabs=sqrt(y(1)**2+y(2)**2+y(3)**2)
dy(1)=y(4)
dy(2)=y(5)
dy(3)=y(6)
dy(4)=-gm*y(1)/rabs**3
dy(5)=-gm*y(2)/rabs**3
dy(6)=-gm*y(3)/rabs**3
return
end
