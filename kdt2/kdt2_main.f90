implicit none

real y(4), yp(4),work(27),mu_atm,m_keha, a_tau, a_n, vabs, v_tuul, h_max, ro, ro_atm_0, p1, p2, p3, g_rask, r_keha, s_keha, c_keha, v_keha, p_atm, t_atm, pi, r_gaas
real dt, t, tout, relerr, abserr
integer iwork(5), neqn, iflag, nt, it
common g_rask,ro_atm_0,p1,p2,p3,v_tuul,h_max ! globaalsete muutujate defineerimine
external f
open(10,file="veenus_tuul.dat") ! andmefaili avamine, kuhu kirjutatakse simulatsiooni tulemused

pi=3.1415926536 ! Pi konstant
g_rask=8.87 ! veenuse gravitatsiooniline kiirendus
r_keha=0.1 ! m
s_keha=pi*r_keha**2
c_keha=0.47 ! keha kujust tulenev takistuskoefitsient
v_keha=4.*pi*r_keha**3/3 ! keha ruumala
m_keha=3. ! keha mass kilogrammides
p_atm=92*100000. ! atmosfääri rõhk Pa (konverteeritud 92'st barist), info võetud Vikipeediast
t_atm=740. ! Kelvinites, Veenuse temperatuur võetud samuti Vikipeediast
mu_atm=(44.01 * 0.965) + ((14.007 * 2) * 0.035) ! atmosfääri keskmine molaarmass arvestades 96.5% CO2 ja 3.5% N2, võetud Vikipeediast
r_gaas=8314. ! universaalne gaasikonstant, J/(kmol*K)
v_tuul=10. ! m/s
h_max=0. ! maksimaalne kõrgus

ro_atm_0=p_atm*mu_atm/(r_gaas*t_atm) ! ro_atm_0 on atmosfääri tihedus Veenuse pinnal
p1=g_rask*mu_atm/(r_gaas*t_atm) ! atmosfääri tiheduse baromeetrilise valemi eksponentsiaalne tegur (välja arvatud kõrguse tegur)
p2=0.5*c_keha*s_keha/m_keha ! takistusjõu tegur Newtoni teise seadust tuletatud kiirendus
p3=g_rask*v_keha/m_keha ! Archimedese tõukejõu tegur Newtoni teise seadust tuletatud kiirendus

neqn=4 ! võrrandite arv
iflag=1 ! iflag on RKF45 meetodi tööseisundi indikaator
nt=4000 ! ajasammude arv
dt=0.01 ! ajasamm sekundites
t=0. ! algusaja väärtus
tout=0. ! järgmise aja väärtus
relerr=1.e-6 ! relatiivne viga
abserr=1.e-6 ! absoluutne viga

y(1)=0. ! alguskoordinaat x
y(2)=5. ! alguskoordinaat y
y(3)=0. ! algkiirus x projektsioon
y(4)=10. ! algkiirus y projektsioon

do it=1,nt ! peamine tsükkel, mis läbib kõik ajasammud määratud muutujaga "nt"
  tout=t+dt ! ajasammu suurendamine

  call rkf45(f,neqn,y,t,tout,relerr,abserr,iflag,work,iwork) ! RKF45 meetodi rakendamine
  if (iflag /= 2)then
    iflag=2
  endif

  if (y(2) > h_max) then ! suurima kõrguse uuendamine
    h_max = y(2)
  endif

  if (y(2) <0.) then ! kui keha jõuab maapinnale, siis peatatakse simulatsioon
    stop
  endif

  call f(t,y,yp)

  write (10,"(10F15.5)")tout,y,yp(3),yp(4),h_max ! väljundfaili andmete kirjutamine

enddo

stop
end

subroutine f(t,y,yp) ! RKF45 meetodi jaoks vajaliku funktsiooni defineerimine, mis arvutab keha kiirenduse
real y(4), yp(4)
common g_rask,ro_atm_0,p1,p2,p3,v_tuul,h_max ! globaalsete muutujate defineerimine, selleks et saaks neid kasutada alamprogrammis
yp(1)=y(3) ! kiiruse x projektsioon
yp(2)=y(4) ! kiiruse y projektsioon
ro=ro_atm_0*exp(-p1*y(2)) ! atmosfääri tihedus kõrgusel y(2) (Veenuse pinnast)
vabs=sqrt((y(3) - v_tuul)**2+y(4)**2) ! keha kiirus atmosfääri suhtes, mis võtab arvesse tuule kiirust
yp(3)=-p2*ro*vabs*(y(3) - v_tuul) ! keha kiirendus x projektsioon, mis võtab arvesse takistusjõudu ja tuule kiirust
yp(4)=-g_rask-p2*ro*vabs*y(4)+ro*p3 ! keha kiirendus y projektsioon, mis võtab arvesse raskusjõudu, takistusjõudu ja Archimedese tõukejõudu
return
end
