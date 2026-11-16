clear
clf

res = load("dim2_tuul.dat");

hold on

plot(res(:,2), res(:,3));


n = length(res(:,1))
t = 1:20:n;
quiver(res(t,2), res(t,3), res(t,4), res(t,5), 0.5);

quiver(res(t,2), res(t,3), res(t,6), res(t,7), 0.5);

legend("traj", "kiirus", "kiirendus")
grid on
