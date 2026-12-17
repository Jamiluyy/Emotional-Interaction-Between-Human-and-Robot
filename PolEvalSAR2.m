clc; close all;
load('PSAR2.mat');
y = zeros(1,4);
for i = 1:length(y)
    y(i) = length(indexlist(P,i));
end
figure(1)
bar(y, 'BarWidth', 0.5)
% xticks([1 2 3 4])
xticks(1:4)
xticklabels({'x_b_H','x_b_T','x_b_E','x_b_M'})
% title('Histogram of the optimal policy')
xlim([0.5 4.5])
xlabel('Optimal Actions in the MDP Policy');
ylabel('Number of States')
% grid on
% end of the histogram

a1 = indexlist(P,4);      %action investigate in policy, whats the value of that action with optimal policy in P
S1 = zeros(length(a1),10);  % store all the possible states corresponding to policy a1 
for j = 1:length(a1)        % by changing from 1-7 it means you are selecting from d1 to noop in order
    S1(j,:) = index2SSAR2(a1(j));
end
% figure(2)
% subplot(521)
% plot(S1(:,1),'LineWidth',1.5)
% % title('Value of state variables in the states where \mu_g_3 is optimal action')
% ylabel('xhH')
% subplot(522)
% plot(S1(:,2),'LineWidth',1.5)
% ylabel('xhT')
% subplot(523)
% plot(S1(:,3),'LineWidth',1.5)
% ylabel('xhE')
% subplot(524)
% plot(S1(:,4),'LineWidth',1.5)
% ylabel('xhM')
% subplot(525)
% plot(S1(:,5),'LineWidth',1.5)
% ylabel('xbH')
% subplot(526)
% plot(S1(:,6),'LineWidth',1.5)
% ylabel('xbT')
% subplot(527)
% plot(S1(:,7),'LineWidth',1.5)
% ylabel('xbE')
% subplot(528)
% plot(S1(:,8),'LineWidth',1.5)
% ylabel('xbM')
% subplot(529)
% plot(S1(:,9),'LineWidth',1.5)
% ylabel('xa')
% subplot(5, 2, 10)
% plot(S1(:,10),'LineWidth',1.5)
% ylabel('xo')