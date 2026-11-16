implicit none
real work(39),y(6),m_maa,m_keha,a(6),gm,r_maa,G,v1
real t,tout,relerr,abserr,dt,ekin,epot,etot,vabs,aabs,r
integer iwork(5),n,i,iflag,neqn
common gm
external func
open(10,file="kepler.dat")

relerr=1.e-7
abserr=1.e-7
m_maa=5.97219e+24
m_keha=2000.
r_maa=6371.
G=6.67408e-11
gm=G*m_maa*1.e-9
t=0.
y=(/6471.,0.,0.,0.,8.,0./)

r=sqrt(y(1)**2+y(2)**2+y(3)**2)
v1=sqrt(G*m_maa*1.e-3/r)
print *,r-r_maa," [km]",v1," [m/s]"
n=5400
dt=100.
! y(5)=v1/1000.

t=0.
iflag=1
neqn=6
do i=1,n
tout=t+dt
call rkf45(func,neqn,y,t,tout,relerr,abserr,iflag,work,iwork)
if(iflag.ne.2)then
iflag=2
endif
r=sqrt(y(1)**2+y(2)**2+y(3)**2)
if (r <= r_maa) then
print *,"ERROR h=",r,"<0"
stop
endif

call func(t,y,a)
vabs=sqrt(y(4)**2+y(5)**2+y(6)**2)
aabs=sqrt(a(4)**2+a(5)**2+a(6)**2)
ekin=0.5*m_keha*vabs*vabs*1.e6
epot=-G*m_keha*m_maa*1.e-3/r
etot=ekin+epot
write(10,'(100e20.10)') tout,y,a(4:6),r,vabs,aabs,ekin,epot,etot
enddo

stop
end

subroutine func(t,y,dy)
common gm
real y(6),dy(6),r
r=sqrt(y(1)**2+y(2)**2+y(3)**2)
dy(1)=y(4)
dy(2)=y(5)
dy(3)=y(6)
! newton's law of gravitation F = G*M*m/r^2
! newton's second law F = m*a => a = F/m
! replacing F in the second equation gives a = G*M/r^2
dy(4)=-(gm/r**2) * (y(1)/r) ! magnitude of the acceleration * x component of the unit vector from earth to satellite
dy(5)=-(gm/r**2) * (y(2)/r) ! a_x / r gives the x component of the acceleration vector between 0-1
dy(6)=-(gm/r**2) * (y(3)/r)
return
end
