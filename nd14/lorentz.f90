implicit none
real y(6),dy(6),e(3),b(3),q,m
real dt,abserr,relerr,t,tout,qm
integer iflag,nt,i,neqn
common qm,b,e
external func
namelist /input/q,m,nt,dt,abserr,relerr,b,e,y
open(10,file="lorentz.in")
open(20,file="lorentz.dat")

read(10,input)
print input
qm=q/m
neqn=6
t=0.
tout=0.
iflag=1

do i=1,nt
tout=t+dt
call r4_rkf45(func,neqn,y,dy,t,tout,relerr,abserr,iflag)
if(iflag /= 2) then
iflag=2
endif

write(20,*) tout,y
enddo

stop
end
	
subroutine func(t,y,dy)
implicit none
real y(6),dy(6),b(3),e(3)
real qm,t
common qm,b,e
dy(1)=y(4)
dy(2)=y(5)
dy(3)=y(6)
dy(4)=qm*(y(5)*b(3)-y(6)*b(2)+e(1))
dy(5)=qm*(y(6)*b(1)-y(4)*b(3)+e(2))
dy(6)=qm*(y(4)*b(2)-y(5)*b(1)+e(3))
return
end
