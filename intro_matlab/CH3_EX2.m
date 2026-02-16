f_0 = 900;
h_Bs = 100;
h_Ms = 3;
d = 3;
function Pl_cost=pl_urban(f_0,h_Bs,h_Ms,d)
    ahms=(1.1*log10(f_0)-0.7)*h_Ms-(1.56*log10(f_0)-0.8);
    Pl_cost=69.55+26.16*log10(f_0)-13.82*log10(h_Bs)-ahms+(44.9-6.55*log10(h_Bs))*log10(d);
end
pl_cost=pl_urban(f_0,h_Bs,h_Ms,d);
display(pl_cost);

%%
f_0 = 2e3;
h_Bs = 100;
h_Ms = 3;
d = 8;
function Pl_cost=pl_urbancost(f_0,h_Bs,h_Ms,d)
    ahms=(1.1*log10(f_0)-0.7)*h_Ms-(1.56*log10(f_0)-0.8);
    Pl_cost=46.3+33.9*log10(f_0)-13.82*log10(h_Bs)-ahms+(44.9-6.55*log10(h_Bs))*log10(d);
end
pl_cost=pl_urbancost(f_0,h_Bs,h_Ms,d);
display(pl_cost);
%% %
if f_0>150 && f_0<1500
    plcost=pl_urban(f_0,h_Bs,h_Ms,d);
elseif f_0>=1500 && f_0<=12000
    plcost=pl_urbancost(f_0,h_Bs,h_Ms,d);
end
fprintf('%d pathloss' , plcost);