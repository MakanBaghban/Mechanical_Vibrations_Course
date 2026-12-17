clear all
clc
%% TIME SPAN
t0=0; %seconds
tf=25;
tspan=[t0,tf];
tt15=0:0.05:15;
tt10=0:0.05:10;
%% INITITAL CONDITION
x0=5*pi/180; % theta0 (in radians)
xd0=0; %thetadot0
IC=[x0,xd0];
%% GLOBAL CONSTANTS
m=1; %mass
g=9.81; %m/s^2
L=1; %meter
wn=sqrt(g/L);
%% ODE45
%-----------------THETA
[time_a, state_values_a]=ode45(@a,tspan,IC);
subplot(2,3,1);
plot(time_a,state_values_a(:,1),'r');
hold on

[time_b, state_values_b]=ode45(@b,tspan,IC);
plot(time_b,state_values_b(:,1),'b');
hold on

[time_c, state_values_c]=ode45(@c,tspan,IC);
plot(time_c,state_values_c(:,1),'g')
legend('under damped','Critically damped','over damped')
title('Theta.VS.time (analytical method)')
hold on
%-----------------OMEGA
subplot(2,3,2);
plot(time_a,state_values_a(:,1),'r');
%legend('under')
hold on

plot(time_b,state_values_b(:,2),'b');
%legend('Cc')
hold on

plot(time_c,state_values_c(:,2),'g')
legend('under damped','Critically damped','over damped')
title('omega.time (analytical method)')
hold on

subplot(2,3,3);
plot(state_values_a(:,1),state_values_a(:,2),'c');
title('omega.theta under damped')
hold on
%--------------PHASE PLANE
subplot(2,3,4);
plot(state_values_b(:,1),state_values_b(:,2),'c');
title('omega.theta critically damped')
hold on
subplot(2,3,5);
plot(state_values_c(:,1),state_values_c(:,2),'c');
title('omega.theta over damped')
hold on
%--------------FORCED vibration
subplot(2,3,6);
[time_a, state_values_a]=ode45(@a_forced,tspan,IC);
plot(time_a,state_values_a(:,1),'c');
title('Forced Vibration of pendulum')
%% A FUNCTION (underdamped)
function sdot= a(t,s)
m=1;% mass
g=9.81; %m/s^2
l=1;% meter
zei=0.1;
wn=sqrt(g/l);
sdot=[s(2);-2*zei*wn*s(2)-wn^2*s(1)]; 
end
%% B FUNCTION (CRITICALLY damped)
function sdot= b(t,s)
m=1;% mass
g=9.81; %m/s^2
l=1;% meter
zei=1;
wn=sqrt(g/l);

sdot=[s(2);-2*zei*wn*s(2)-wn^2*s(1)]; 
end
%% C FUNCTION (overdamped)
function sdot= c(t,s)
m=1;% mass
g=9.81; %m/s^2
l=1;% meter
zei=1.5;
wn=sqrt(g/l);
sdot=[s(2);-2*zei*wn*s(2)-wn^2*s(1)]; 
end
%% A FUNCTION (underdamped __ forced)
function sdot= a_forced(t,s)
m=1;% mass
g=9.81; %m/s^2
l=1;% meter
zei=0.1;
wn=sqrt(g/l);
sdot=[s(2);-2*zei*wn*s(2)-wn^2*s(1) + 1.5*sin(10*wn*t)]; 
end
