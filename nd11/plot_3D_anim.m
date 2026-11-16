clear
clf
a = load('kepler.dat');

% Vasakpoolene piirkond
subplot(1,2,1);
hold on
grid on
axis equal

% 3D Maa joonistamine
R = 6371;
im= imread('earth1.jpg');
[x,y,z]=sphere(50);
surf(x*R,y*R,-z*R,im,'FaceColor','texturemap','Edgecolor','none');

% Sattelliidi trajektoori joonistamine
plot3(a(:,2),a(:,3),a(:,4))

xlim([-10000 10000])
ylim([-10000 10000])
xlabel('X [km]')
ylabel('Y [km]')
zlabel('Z [km]')
title('Satelliidi liikumine')
view(-45,20)

% Vektorite skaleerimine (km pikkust ühiku kohta)
sv = 500;   % kiirus [km/s]   -> ~3900 km nool
sa = 2e5;   % kiirendus [km/s^2] -> ~1900 km nool

      % Loome markerid satelliidi asukoha, kiiruse ja kiirenduse kuvamiseks
sat = plot3(a(1,2),a(1,3),a(1,4),'ro','MarkerFaceColor','red','MarkerSize',5);
vvec = quiver3(a(1,2),a(1,3),a(1,4),sv*a(1,5),sv*a(1,6),sv*a(1,7),...
    'AutoScale','off','LineWidth',1.5);
avec = quiver3(a(1,2),a(1,3),a(1,4),sa*a(1,8),sa*a(1,9),sa*a(1,10),...
    'AutoScale','off','LineWidth',1.5);
legend('Maa','traj','sat','v','a')

% Parempoolne piirkond — energiad
subplot(1,2,2);
hold on
grid on

plot(a(:,1),a(:,14),'b')
plot(a(:,1),a(:,15),'r')
plot(a(:,1),a(:,16),'g')

xlabel('Aeg [s]')
ylabel('Energiad')
title('Energia muutumine')

        %Loome markerid energiate kuvamiseks.
ekin = plot(a(1,1),a(1,14),'o','MarkerFaceColor','blue');
epot = plot(a(1,1),a(1,15),'o','MarkerFaceColor','red');
etot = plot(a(1,1),a(1,16),'o','MarkerFaceColor','green');
legend('Ekin','Epot','Etot')

% Animatsioon
samm = 5;   % iga mitmes rida joonistada (1 = kõik)
for i = 1:samm:size(a,1)

    % Akna sulgemisel lõpeta
    if ~isvalid(sat)
        return
    end

    % Satelliidi asukoht
    set(sat,'XData',a(i,2),'YData',a(i,3),'ZData',a(i,4))

    % Vektorite alguspunktid ja komponendid
    set(vvec,'XData',a(i,2),'YData',a(i,3),'ZData',a(i,4), ...
        'UData',sv*a(i,5),'VData',sv*a(i,6),'WData',sv*a(i,7))
    set(avec,'XData',a(i,2),'YData',a(i,3),'ZData',a(i,4), ...
        'UData',sa*a(i,8),'VData',sa*a(i,9),'WData',sa*a(i,10))

    % Energia markerite asukoht
    set(ekin,'XData',a(i,1),'YData',a(i,14))
    set(epot,'XData',a(i,1),'YData',a(i,15))
    set(etot,'XData',a(i,1),'YData',a(i,16))

    drawnow
    pause(0.01)
end
