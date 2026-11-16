clear
clf
r=load('kepler.dat');
mkr=6371.;

subplot(1,2,1)
nt=length(r(:,1));
t=1:300:nt;
%f1=figure(1);
%set(gcf,'Position',[100 100 1000 1000]);
hold on;
axis equal;
im= imread('earth1.jpg');
[x,y,z]=sphere(50);
surf(x,y,-z,im,'FaceColor','texturemap','Edgecolor','none')
plot3(r(:,2)./mkr,r(:,3)./mkr,r(:,4)./mkr);
quiver3 (r(t,2)./mkr,r(t,3)./mkr,r(t,4)./mkr,r(t,5),r(t,6),r(t,7),'Color','black','AutoScaleFactor',0.5);
quiver3 (r(t,2)./mkr,r(t,3)./mkr,r(t,4)./mkr,r(t,8),r(t,9),r(t,10),'Color','red','AutoScaleFactor',0.5);
view(-45,2);
legend('Maa','traj','v','a');
grid on;

subplot(1,2,2)
hold on
plot(r(:,1),r(:,14))
plot(r(:,1),r(:,15))
plot(r(:,1),r(:,16))
grid on