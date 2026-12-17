clc;close all;
load('PSAR2.mat');
N = NextStateSAR2();
T = TransProbSAR2();
S = [0 0 0 0 0 0 0 0 0 0]; %initial state 1 (H,T,E,M,a,o)
% S = [0 1 0 1 0 0 0 0 0 2];
k = 20;
p = 1;
pt = 1;
nextstate = zeros(k,10);
nextstate(1,:) = S;
V = zeros(k,1);
for q = 1:k
    if (q>3) && (q<13)
        S(10) = 1;
    elseif (q>=13)
        S(10) = 2;
    end
    i = S2indexSAR2(S);
    pt = pt*p;
    if q == 1
        V(q) = R(i);
    else
        V(q) = R(i) + V(q-1)*pt;
    end
    a = P(i);
    f = findmax(T(i,:));
    S = index2SSAR2(N(i,(a-1)*32+f));
    p = T(i,f);
    nextstate(q+1,:) = S;
end
figure(1)
subplot(211)
plot(nextstate(:,1),'s-','linewidth',2.5);
hold on;
plot(nextstate(:,2),'-g','linewidth',2.5);
plot(nextstate(:,3),':or','linewidth',2.5);
plot(nextstate(:,4),'*--c','linewidth',2.5);
grid on;
legend('xhH','xhT','xhE','xhM')
xlabel('Number of Decision Epochs')
ylabel('Human Emotions')
subplot(212)
plot(nextstate(:,5),'s-','linewidth',2.5);
hold on;
plot(nextstate(:,6),'.-g','linewidth',2.5);
plot(nextstate(:,7),':or','linewidth',2.5);
plot(nextstate(:,8),'*--c','linewidth',2.5);
grid on;
legend('xbH','xbT','xbE','xbM')
xlabel('Number of Decision Epochs')
ylabel('Robot Emotions')
figure(2)
subplot(211)
plot(nextstate(:,9),'linewidth',2.5);
xlabel('Number of Decision Epochs')
ylabel('Attention Level')
subplot(212)
plot(nextstate(:,10),'linewidth',2.5);
xlabel('Number of Decision Epochs')
ylabel('Other Humans')