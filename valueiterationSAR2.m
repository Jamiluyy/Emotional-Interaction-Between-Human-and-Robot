clc;close all;
R = rewardSAR2();
N = NextStateSAR2();
T = TransProbSAR2();
gamma = 0.95;
V = R;
P = V;
itr = 0;
err = 1e2;
v = zeros(1,512);
while (abs(err)>1e-6)
    Vp = V;
    for i = 1:length(R)
        for k = 1:512
            v(k) = V(N(i,k));
        end
        V(i) = vcalcSAR2(gamma,v,T(i,:),R(i));
    end
    itr = itr+1;
    err = norm(V-Vp);
end
for j = 1:length(R)
    for k = 1:512
        v(k) = V(N(j,k));
    end
    P(j) = pcalcSAR2(gamma,v,T(j,:),R(j));
end
save('PSAR2','P');
save('VSAR2','V');