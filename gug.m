
clear all
%DF-e2e
l1=linspace(0,0.76,1000);
y1=[(l1+2*l1^2+l1^3)]/[(1+l1)^3];

y2=[7/2*l1^2+2*l1^3+(l1^4)/4]/[1+3*l1+(9/2*l1^2)+2*l1^3+(l1^4/4)];

%DF-hbh
l2=linspace(0,0.95,1000);
y2=4./(0.95-l2)+1./(2.85-l2);
%AF-e2e
l3=linspace(0,2.31,1000);
y3=5./(2.32-l3);


plot(l1,y1,'r',l2,y2,'k',l3,y3,'b')
axis([0 2.5 0 80])
legend('DF-e2e','DF-hbh','AF-e2e')
ylabel('Delay T')
xlabel('Arrival rate (\lambda)')
grid on                          

%%

clear all
%AF-e2e
l1=linspace(0,0.45,1000);
y1=5./(0.5-l1);
%DF-e2e
l2=linspace(0,0.16,1000);
y2=1./(2.1-l2)+1./(0.7^2-l2)+1./(0.7^3-l2)+1./(0.7^4-l2)+1./(0.7^5-l2);
%DF-hbh
l3=linspace(0,0.7,1000);
y3=4./(0.7-l3)+1./(2.1-l3);


plot(l1,y1,'r',l2,y2,'k',l3,y3,'b')
axis([0 0.7 0 100])
legend('AF-e2e','DF-e2e','DF-hbh')
ylabel('Delay T')
xlabel('Arrival rate (\lambda)')
grid on

%%
clear all
p=linspace(0.05,0.95,5000);
%AF-e2e
t1=5./(3*(1-p).^5-0.1);
%DF-e2e
t2=1./((1-p).^5-0.1)+1./((1-p).^4-0.1)+1./((1-p).^3-0.1)+1./((1-p).^2-0.1)+1./(3*(1-p)-0.1);
%DF-hbh
t3=4./((1-p)-0.1)+1./(3*(1-p)-0.1);

plot(p,abs(t1),p,abs(t2),p,abs(t3))
axis([0 1 0 200])
grid on
xlabel('P_{error}')
ylabel('Delay T')
legend('AF-e2e','DF-e2e','DF-hbh')


%%


clear all
p=linspace(0.05,0.95,5000);
%AF-e2e
t1=5./(3*(1-p).^5-0.6);
%DF-e2e
t2=1./((1-p).^5-0.6)+1./((1-p).^4-0.6)+1./((1-p).^3-0.6)+1./((1-p).^2-0.6)+1./(3*(1-p)-0.6);
%DF-hbh
t3=4./((1-p)-0.6)+1./(3*(1-p)-0.6);

plot(p,abs(t1),p,abs(t2),p,abs(t3))
axis([0 1 0 200])
legend('AF-e2e','DF-e2e','DF-hbh')
xlabel('P_{error}')
ylabel('Delay T')
grid on























