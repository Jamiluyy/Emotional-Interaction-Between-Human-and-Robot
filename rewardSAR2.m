function R = rewardSAR2()
R = -ones(1536,1);
k = 1;
for xhH = 0:1
    for xhT = 0:1
        for xhE = 0:1
            for xhM = 0:1
                for xbH = 0:1
                    for xbT = 0:1
                        for xbE = 0:1
                            for xbM = 0:1
                                for xa = 0:1
                                    for xo = 0:2
                                       % a1 = 100; a2 = 200; a3 = 50; a4 = 150; a5 = 100;
					a1 = 200; a2 = 180; a3 = 160; a4 = 170; a5 = 300;
                                        R(k) = a1*xhH + a2*xhT + a3*xhE + a4*xhM + a5*xa;
                                        k = k + 1;
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end