clear
clf
res=load('lorentz.dat');

hold on
axis equal
plot3(res(:,2),res(:,3),res(:,4),'r');
grid on
xlabel('x');ylabel('y');
  zlabel('z');