function N = NextStateSAR2()
N = -ones(1536,32*16);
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
                                        j =1;
                                        for xbHn = 0:1
                                            for xbTn = 0:1
                                                for xbEn = 0:1
                                                    for xbMn = 0:1
                                                        for xhHn = 0:1
                                                            for xhTn = 0:1
                                                                for xhEn = 0:1
                                                                    for xhMn = 0:1
                                                                        for xan = 0:1
                                                                            N(k,j) = S2indexSAR2([xhHn xhTn xhEn xhMn xbHn xbTn xbEn xbMn xan xo]);
                                                                            j = j+1;
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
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
% list of actions = truth table of xbH xbT xbE xbM