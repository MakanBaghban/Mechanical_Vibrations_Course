%-------------------------------------------------------------------------
%--------------Simple pendulum animator Numerical Method------------------
%-------------------------------------------------------------------------
clc;
clear all;
close all;
L= 1;  % Length of Pendulum
g=9.81; % Gravity 
m=1; % mass
wn=sqrt(g/L);
tt15=0:0.05:15;
%% TIME SPAN
t0=0; %seconds
tf=15;
tspan=[t0,tf];
dt=max(tt15)/length(tt15);
N=length(tt15);
%% COLLECT USER'S DATA
global zei_d
prompt_zei = " define ZEI : ";
zei_d=input(prompt_zei);
prompt_x0 = " define theta in t=0 (radians): ";
x0= input(prompt_x0);
prompt_xd0 = " define theta_dot in t=0 (radians/second) : ";
xd0= input(prompt_xd0);
IC=[x0,xd0];
%%
if zei_d>1
    temp=1; %underdamped
end
if zei_d==1
    temp=2; %critically damped
end
if zei_d<1
    temp=3; %overdamped
end
%% SWTICH BETWEEN DIFFERENT ZEI CONDITIONS
switch temp
    case 1 %underdamped
        w=sqrt(1-zei_d^2)*wn;
        [time_a, state_values_a]=ode45(@a,tt15,IC);
        xtd = state_values_a(:,1);
        xtd_dot = state_values_a(:,2);

    case 2 %critically damped   
        [time_b, state_values_b]=ode45(@b,tt15,IC);
        xtd = state_values_b(:,1);
        xtd_dot = state_values_b(:,2);
    case 3 %overdamped
        [time_c, state_values_c]=ode45(@c,tt15,IC);
        xtd = state_values_c(:,1);
        xtd_dot = state_values_c(:,2);
end
%%
 %-----------------------------------------------------------------------
 %--------Energy Calculations--------------------------------------------
 %-----------------------------------------------------------------------

 % CARETSIAN POSITIONING
 for i=1:N
     X(i)=L*sin(xtd(i)); 
     Y(i)=-L*cos(xtd(i));
 end
 T=0.5*m*(L^2)*(xtd_dot.^2); % Kinetic energy (T)
 T=T/max(T); % normalized potential energy (V)
 V=(m*g*Y)+g; % potential energy (V)
 V=V/max(V); % normalized potential energy (V)
 E=T+V; % total normalized energy (E)
%%
for i=1:N
    figure(1)
    subplot(1,2,1)
    plot(X(i),Y(i),'.','markersize',65); 
    axis([-1 1  -1.1 0]);
    line([0 X(i)], [0 Y(i)],'Linewidth',2);
    xlabel('X'); 
    ylabel('Y'); 
    titlestring = ['pendulum motion at t =',num2str(i*dt), 'seconds'];
    title(titlestring ,'fontsize',14);                            
    h=gca; 
    get(h,'FontSize') ;
    set(h,'FontSize',14);
    fh = figure(1);
    set(fh, 'color', 'white'); 
    
    subplot(1,2,2)
    plot(tt15(i),T(i),'.','markersize',10,'MarkerEdgeColor','g')
    hold on
    plot(tt15(i),V(i),'.','markersize',10,'MarkerEdgeColor','r')
    hold on 
    plot(tt15(i),T(i)+V(i),'.','markersize',10,'MarkerEdgeColor','k')
    legend('Kinetic energy (T)','Potential energy (V)','Mechanical energy (E)')
    
    title('Energy vs time' ,'fontsize',14);  
    xlabel('time ','fontsize',14); 
    ylabel('energy','fontsize',14); 
    axis([ 0 10 0 2.5])
    h=gca; 
    get(h,'FontSize') ;
    set(h,'FontSize',14);
    fh = figure(1);
    set(fh, 'color', 'white');  
    Yr=getframe;
end
 movie(Yr)
 
%.........................................................................
%% A FUNCTION (underdamped)
function sdot= a(t,s)
m=1;% mass
g=9.81; %m/s^2
l=1;% meter
%zei=0.1;
global zei_d
wn=sqrt(g/l);
sdot=[s(2);-2*zei_d*wn*s(2)-wn^2*s(1)]; 
end
%% B FUNCTION (CRITICALLY damped)
function sdot= b(t,s)
m=1;% mass
g=9.81; %m/s^2
l=1;% meter
%zei=1;
wn=sqrt(g/l);
global zei_d
sdot=[s(2);-2*zei_d*wn*s(2)-wn^2*s(1)]; 
end
%% C FUNCTION (overdamped)
function sdot= c(t,s)
m=1;% mass
g=9.81; %m/s^2
l=1;% meter
%zei_d
global zei_d
wn=sqrt(g/l);
sdot=[s(2);-2*zei_d*wn*s(2)-wn^2*s(1)]; 
end