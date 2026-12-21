clear all
clc
%% TIME SPAN
t0=0; %seconds
tf=15;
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
%% UNDER DAMPED OSCILLATION (ANALYTICAL METHOD)
zei_a=0.1;
w=sqrt(1-zei_a^2)*wn;
syms aa bb k l
eq1 = exp(-zei_a*wn.*k).*(aa.*cos(w.*k) +bb.*sin(w.*k));
eq2 = diff(eq1,k);
eq3 = subs(eq1,k,0) ==x0;
eq4 = subs(eq2,k,0) ==xd0;
[A] = solve(eq3,aa);
%a=A(1);
[B] = solve(eq4,bb);
BB(1)=subs(B(1),aa,A(1));
subplot(2,3,1);
xt_syms = exp(-zei_a*wn.*l).*(A(1).*cos(w.*l) +BB(1).*sin(w.*l)); %theta
xta_dot=eval(subs(diff(xt_syms,l),l,tt15)); %theta dot
xta = exp(-zei_a*wn.*tt15).*(A(1).*cos(w.*tt15) +BB(1).*sin(w.*tt15));
plot(tt15,xta,'r')
hold on
subplot(2,3,2);
plot(tt15,xta_dot,'r')
hold on
subplot(2,3,3);
plot(xta,xta_dot,'r');
title('omega.VS.theta under damped')
%% CRITICALLY DAMPED OSCILLATION (ANALYTICAL METHOD)
zei_b=1;
c1b=x0;
c2b=xd0+wn*x0;
xtb=(c1b+c2b.*tt15).*exp(-wn.*tt15);
subplot(2,3,1);
plot(tt15,xtb,'b');hold on
xtb_dot=(-wn*c1b-wn*c2b.*tt15+c2b).*exp(-wn.*tt15);
title('angular displacement. VS .time')
subplot(2,3,2);
plot(tt15,xtb_dot,'b');hold on
title('angular velocity. VS .time')
subplot(2,3,4);
plot(xtb,xtb_dot,'b');
title('omega.VS.theta Cc damped')
%% OVER DAMPED OSCILLATION (ANALYTICAL METHOD)\
zei_c=1.5;
c1c=(x0*wn*(zei_c+sqrt((zei_c^2)-1))+xd0)/(2*wn*sqrt((zei_c^2)-1));
c2c=(-x0*wn*(zei_c-sqrt((zei_c^2)-1))-xd0)/(2*wn*sqrt((zei_c^2)-1));
s1=wn*(-zei_c+sqrt((zei_c^2)-1));
s2=wn*(-zei_c-sqrt((zei_c^2)-1));
xtc=c1c*exp(s1*tt15)+c2c*exp(s2*tt15);
subplot(2,3,1);
plot(tt15,xtc,'g');hold on
xtc_dot=c1c*s1*exp(s1*tt15)+c2c*s2*exp(s2*tt15);
legend('under damped','Critically damped','over damped');
subplot(2,3,2);
plot(tt15,xtc_dot,'g'); hold on
legend('under damped','Critically damped','over damped')
subplot(2,3,5);
plot(xtc,xtc_dot,'g');
title('omega.VS.theta over damped')
%%  FORCED vibration
subplot(2,3,6);
[time_a, state_values_a]=ode45(@a_forced,tspan,IC);
plot(time_a,state_values_a(:,1),'c');
title('omega.theta under damped')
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
