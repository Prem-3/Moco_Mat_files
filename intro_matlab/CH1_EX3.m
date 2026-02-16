% 3a
t_power_db = 35;
noise_power_db = -110;
bw = 15e3;
t_power = 10^((t_power_db - 30) / 10);
noise_power = 10^((noise_power_db - 30) / 10);
C = bw*log2(1+(t_power/noise_power));
