clear all;clc;
tt0=0:pi/60: pi;
tau_ratio=zeros(length(tt0),1);

%taylor
for i=1:length(tt0)
    fun = @(tt) (1/pi)*sqrt(1./( (tt.^4-tt0(i)^4)/12 - (tt.^2-tt0(i)^2) ));
    tau_ratio(i) = integral(fun,-tt0(i),+tt0(i));
end
plot(tt0*180/pi, tau_ratio)
hold on
%precise
for i=1:length(tt0)
    fun = @(tt) (0.5/pi)*sqrt(2./( cos(tt) -cos(tt0(i))));
    tau_ratio(i) = integral(fun,-tt0(i),+tt0(i));
end
plot(tt0*180/pi, tau_ratio)
legend('taylor','exact ans')

%linear aprox