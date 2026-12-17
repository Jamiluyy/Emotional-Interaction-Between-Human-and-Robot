function P = pcalcSAR2(gamma,v,T,R)
u = zeros(16,1);
for q = 1:16
    u(q) = R + gamma*sum(v(1+(q-1)*32:q*32).*T);
end
P = findmax(u);