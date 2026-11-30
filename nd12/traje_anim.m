clear
clf
a = load('maandumine.dat');
% Veerud: 1 t, 2-4 x,y,z [km], 5-7 vx,vy,vz [km/s], 8 h [km], 9 |v| [m/s], 10 |a| [m/s^2]

R  = 6371;      % Maa raadius [km]
g0 = 9.82;      % [m/s^2]
L  = asin(a(:,3)./sqrt(a(:,2).^2+a(:,3).^2+a(:,4).^2))*R;   % teepikkus pinnal [km]

suurenda = true;   % true = suumi maandumise piirkonda, false = kogu Maa

% Vasakpoolne piirkond — 3D trajektoor
subplot(2,2,[1 3]);
hold on
grid on
axis equal

% 3D Maa joonistamine
im = imread('earth1.jpg');
[x,y,z] = sphere(100);
surf(x*R,y*R,-z*R,im,'FaceColor','texturemap','Edgecolor','none');

% Trajektoor
plot3(a(:,2),a(:,3),a(:,4),'r','LineWidth',1.5)

if suurenda
    % Trajektoor on ~1700 km pikk ja ainult ~90 km kõrgusel -> suumi sisse
    m  = 500;  % varu [km]
    xlim([min(a(:,2))-m, max(a(:,2))+m])
    ylim([min(a(:,3))-m, max(a(:,3))+m])
    zlim([-m-500, m+500])
    view(-60,30)
else
    xlim([-8000 8000]); ylim([-8000 8000]); zlim([-8000 8000])
    view(-45,20)
end
xlabel('X [km]')
ylabel('Y [km]')
zlabel('Z [km]')
title('Maandumise trajektoor')

% Kiirusvektori skaleerimine
sv = 50;   % 1 km/s -> 50 km nool

keha = plot3(a(1,2),a(1,3),a(1,4),'yo','MarkerFaceColor','yellow','MarkerSize',6);
vvec = quiver3(a(1,2),a(1,3),a(1,4),sv*a(1,5),sv*a(1,6),sv*a(1,7), ...
    'AutoScale','off','LineWidth',1.5,'Color','c');
legend('Maa','traj','keha','v')

% Parem üleval — kõrgus vs teepikkus (kõrgus on siin nähtav, 3D-s mitte)
subplot(2,2,2);
hold on
grid on
plot(L,a(:,8),'b')
hL = plot(L(1),a(1,8),'ro','MarkerFaceColor','red');
xlabel('Teepikkus [km]')
ylabel('Kõrgus [km]')
title('Kõrgus vs teepikkus')

% Parem all — ülekoormus
subplot(2,2,4);
hold on
grid on
plot(a(:,1),a(:,10)/g0,'b')
hg = plot(a(1,1),a(1,10)/g0,'ro','MarkerFaceColor','red');
[gmax,imax] = max(a(:,10)/g0);
plot(a(imax,1),gmax,'k^')
text(a(imax,1),gmax,sprintf('  max %.2f g',gmax))
xlabel('Aeg [s]')
ylabel('a/g')
title('Ülekoormus')

% Animatsioon
samm = 3;   % iga mitmes rida joonistada (1 = kõik)
for i = 1:samm:size(a,1)

    % Akna sulgemisel lõpeta
    if ~isvalid(keha)
        return
    end

    set(keha,'XData',a(i,2),'YData',a(i,3),'ZData',a(i,4))
    set(vvec,'XData',a(i,2),'YData',a(i,3),'ZData',a(i,4), ...
        'UData',sv*a(i,5),'VData',sv*a(i,6),'WData',sv*a(i,7))
    set(hL,'XData',L(i),'YData',a(i,8))
    set(hg,'XData',a(i,1),'YData',a(i,10)/g0)

    drawnow
    pause(0.02)
end
