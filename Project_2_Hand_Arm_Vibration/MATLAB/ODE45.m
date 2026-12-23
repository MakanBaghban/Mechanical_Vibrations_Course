clc,clear all
t0=0;
tf=0.3;
tspan=[t0,tf];
%% ---------------------EXPLANATION----------------------
% % STEP1:
%     x3=Y;
%     stp1=ode45 func
% % STEP2:
%     x4=Y;
%     stp2=ode45 func
% % STEP3:
%     x4=x3=Y;
%     stp3=ode45 func
%% initial conditions (system is at rest)
x0=0;xd0=0;
x1=0;xd1=0;
x2=0;xd2=0;
x3=0;xd3=0;
x4=0;xd4=0;

IC_stp2=[x0,xd0,x1,xd1,x2,xd2,x3,xd3];
IC_stp3=[x0,xd0,x1,xd1,x2,xd2];
IC_stp1=[x0,xd0,x1,xd1,x2,xd2,x4,xd4];
%% ------------------------ODE45-------------------------
[time_stp1, state_values_stp1]=ode45(@stp1,tspan,IC_stp1);
[time_stp2, state_values_stp2]=ode45(@stp2,tspan,IC_stp2);
[time_stp3, state_values_stp3]=ode45(@stp3,tspan,IC_stp3);
%% figure 1 - stp1 
figure(1);
subplot(2,4,1);
plot(time_stp1, state_values_stp1(:,1));title('X0');
hold on
subplot(2,4,2);
plot(time_stp1, state_values_stp1(:,2));title('X0 dot');
hold on
subplot(2,4,3);
plot(time_stp1, state_values_stp1(:,3));title('X1');
hold on
subplot(2,4,4);
plot(time_stp1, state_values_stp1(:,4));title('X1 dot');
hold on
subplot(2,4,5)
plot(time_stp1, state_values_stp1(:,5));title('X2');
hold on
subplot(2,4,6)
plot(time_stp1, state_values_stp1(:,6));title('X2 dot');
hold on
subplot(2,4,7)
plot(time_stp1, state_values_stp1(:,7));title('X4');
hold on
subplot(2,4,8)
plot(time_stp1, state_values_stp1(:,8));title('X4 dot');
hold on
%% figure 2 - stp2 
figure(2);
subplot(2,4,1);
plot(time_stp2, state_values_stp2(:,1));title('X0');
hold on
subplot(2,4,2);
plot(time_stp2, state_values_stp2(:,2));title('X0 dot');
hold on
subplot(2,4,3);
plot(time_stp2, state_values_stp2(:,3));title('X1');
hold on
subplot(2,4,4);
plot(time_stp2, state_values_stp2(:,4));title('X1 dot');
hold on
subplot(2,4,5)
plot(time_stp2, state_values_stp2(:,5));title('X2');
hold on
subplot(2,4,6)
plot(time_stp2, state_values_stp2(:,6));title('X2 dot');
hold on
subplot(2,4,7)
plot(time_stp2, state_values_stp2(:,7));title('X3');
hold on
subplot(2,4,8)
plot(time_stp2, state_values_stp2(:,8));title('X3 dot');
hold on
%% figure 3 - stp3
figure(3);
subplot(2,3,1);
plot(time_stp3, state_values_stp3(:,1));title('X0');
hold on
subplot(2,3,2);
plot(time_stp3, state_values_stp3(:,2));title('X0 dot');
hold on
subplot(2,3,3);
plot(time_stp3, state_values_stp3(:,3));title('X1');
hold on
subplot(2,3,4);
plot(time_stp3, state_values_stp3(:,4));title('X1 dot');
hold on
subplot(2,3,5)
plot(time_stp3, state_values_stp3(:,5));title('X2');
hold on
subplot(2,3,6)
plot(time_stp3, state_values_stp3(:,6));title('X2 dot');
%% --------------------SURF------------------
figure(4);
l = length(time_stp3);
xnmatrix1=[state_values_stp1((1:l),1), state_values_stp1((1:l),3),state_values_stp1((1:l),5),state_values_stp1((1:l),7)];
subplot(1,3,1)
surf(xnmatrix1);
view(-55 ,28); title('xn_ time for stp1') ; hold on;

xnmatrix2=[state_values_stp2((1:l),1), state_values_stp2((1:l),3),state_values_stp2((1:l),5),state_values_stp1((1:l),7)];
subplot(1,3,2)
surf(xnmatrix2);
view(-55 ,28); title('xn_ time for stp2') ; hold on;

xnmatrix3=[state_values_stp3((1:l),1), state_values_stp3((1:l),3),state_values_stp3((1:l),5)];
subplot(1,3,3)
surf(xnmatrix3);
view(-55 ,28); title('xn_ time for stp3') ; hold on;
%% -----------------ANIMATION----------------
dt=3*tf/(length(xnmatrix1));
tt=0:dt:0.15;
N=length(tt);
 %figure(5);
for i=1:N
    figure(5)
    
    plot(0+i*10*dt,    xnmatrix3(i,1)+ 0.05, 's','markersize',12,'MarkerEdgeColor','b'); %X0
    hold on
    plot(0+i*10*dt,    xnmatrix3(i,2)+ 0.25 , 's','markersize',15,'MarkerEdgeColor','g'); %X1
    hold on
    plot(i*10*dt,      xnmatrix3(i,3)+ 0.75, 's','markersize',10,'MarkerEdgeColor','r'); %X2
    hold on
    plot(-0.05+i*10*dt,xnmatrix2(i,4)+ 0.65 , 's','markersize',7,'MarkerEdgeColor','c'); %X3
    hold on
    plot(-0.05+i*10*dt,xnmatrix1(i,4)+ 0.45, 's','markersize',7,'MarkerEdgeColor','m'); %X4
    hold on
    % plot Y motion
    plot(-0.05+i*10*dt,    0.05*sin(600*tt(i))+0.55, 'o','markersize',10,'MarkerEdgeColor','k'); %Y
    legend('x0','x1','x2','x3','x4','Y');
    axis([-0.08+i*dt 1+i*dt -0.02 0.8])
    xlabel('TIME'); 
    ylabel('Displacement of Xn'); 
    titlestring = ['systems position (xn: |0<N<4|) at t =',num2str(i*dt), 'seconds'];
    title(titlestring ,'fontsize',14);                            
    h=gca; 
    get(h,'FontSize') ;
    set(h,'FontSize',14);
    fh = figure(5);
    set(fh, 'color', 'white'); 
    Yr=getframe;
end
 movie(Yr)
%% -----------------FUNCTIONS----------------
function sdot=stp1(t,s) % X0 X1 X2 X4
m0=6.015; m1=1.4618; m2=0.0958; m3=0.0338; m4=0.0186;
k0=7568;  k1=2978;   k2=4221;   k3=196038; k4=55564;
c0=106;   c1=134;    c2=52;     c3=122;    c4=126;
y=0.05*sin(600*t);
ydot=30*cos(600*t);
sdot=zeros(8,1);
sdot(1)= s(2);
sdot(2)=-(c0*s(2)+c1*s(2)-c1*s(4)+k0*s(1)+k1*s(1)-k1*s(3))/m0;
sdot(3)=s(4);
sdot(4)=(-(c1+c2+c3)*s(4)-(k1+k2+k3)*s(3)+c1*s(2)+k1*s(1)+c2*s(6)+k2*s(5)+c3*ydot+k3*y)/m1;
sdot(5)=s(6);
sdot(6)=-((c2+c4)*s(6)+(k2+k4)*s(5)+-c2*s(4)-k2*s(3)-c4*s(8)-k4*s(7))/m2;
sdot(7)=s(8);
sdot(8)=-(c4*s(8)+k4*s(7)-c4*s(6)-k4*s(5))/m4;
end

function sdot=stp2(t,s) % X0 X1 X2 X3
m0=6.015; m1=1.4618; m2=0.0958; m3=0.0338; m4=0.0186;
k0=7568;  k1=2978;   k2=4221;   k3=196038; k4=55564;
c0=106;   c1=134;    c2=52;     c3=122;    c4=126;
y=0.05*sin(600*t);
ydot=30*cos(600*t);
sdot=zeros(8,1);
sdot(1)= s(2);
sdot(2)=-(c0*s(2)+c1*s(2)-c1*s(4)+k0*s(1)+k1*s(1)-k1*s(3))/m0;
sdot(3)=s(4);
sdot(4)=(-(c1+c2+c3)*s(4)-(k1+k2+k3)*s(3)+c1*s(2)+k1*s(1)+c2*s(6)+k2*s(5)+c3*s(8)+k3*s(7))/m1;
sdot(5)=s(6);
sdot(6)=-((c2+c4)*s(6)+(k2+k4)*s(5)+-c2*s(4)-k2*s(3)-c4*ydot-k4*y)/m2;
sdot(7)=s(8);
sdot(8)=-(c4*s(8)+k4*s(7)-c4*s(6)-k4*s(5))/m3;
end

function sdot=stp3(t,s) % X0 X1 X2
m0=6.015; m1=1.4618; m2=0.0958; m3=0.0338; m4=0.0186;
k0=7568;  k1=2978;   k2=4221;   k3=196038; k4=55564;
c0=106;   c1=134;    c2=52;     c3=122;    c4=126;
y=0.05*sin(600*t);
ydot=30*cos(600*t);
sdot=zeros(6,1);
sdot(1)= s(2);
sdot(2)=-(c0*s(2)+c1*s(2)-c1*s(4)+k0*s(1)+k1*s(1)-k1*s(3))/m0;
sdot(3)=s(4);
sdot(4)=(-(c1+c2+c3)*s(4)-(k1+k2+k3)*s(3)+c1*s(2)+k1*s(1)+c2*s(6)+k2*s(5)+c3*ydot+k3*y)/m1;
sdot(5)=s(6);
sdot(6)=-((c2+c4)*s(6)+(k2+k4)*s(5)+-c2*s(4)-k2*s(3)-c4*ydot-k4*y)/m2;
end
