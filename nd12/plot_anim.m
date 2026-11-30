clear
clf
a = load('maandumine.dat');

figure

% Vasakpoolene piirkond
subplot(1,3,1);
hold on
grid on

R = 6371;
plot(a(:,1),a(:,8),'b')
h = plot(a(1,1),a(1,8),'ro','MarkerFaceColor','red','MarkerSize',5);
xlabel('Aeg [s]')
ylabel('kõrgus')

% Parempoolne piirkond — energia
subplot(1,3,2);
hold on
grid on
plot(a(:,1),a(:,9),'b')
vabs = plot(a(1,1),a(1,9),'ro','MarkerFaceColor','red','MarkerSize',5);
xlabel('Aeg [s]')
ylabel('kiirus')

subplot(1,3,3);
hold on
grid on
plot(a(:,1),a(:,10),'b')
aabs = plot(a(1,1),a(1,10),'ro','MarkerFaceColor','red','MarkerSize',5);
xlabel('Aeg [s]')
ylabel('kiirus')

% Animatsioon
for i = 1:5:size(a,1)

    % Kõrguse  marker
    set(h,'XData',a(i,1),'YData',a(i,8))

    % Kiiruse marker
    set(vabs,'XData',a(i,1),'YData',a(i,9))

    % Kiiruse marker
    set(aabs,'XData',a(i,1),'YData',a(i,10))

    drawnow
    pause(0.05)

end

