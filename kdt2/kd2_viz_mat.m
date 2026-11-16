clear
clf

res = load("veenus_tuul.dat");

hold on

plot(res(:,2), res(:,3));


n = length(res(:,1))
t = 1:20:n;
quiver(res(t,2), res(t,3), res(t,4), res(t,5), 0.5);

quiver(res(t,2), res(t,3), res(t,6), res(t,7), 0.5);

h_max = res(end,end)
t_total = res(end,1)
x_max = res(end, 2)

legend("traj", "kiirus", "kiirendus")
grid on
