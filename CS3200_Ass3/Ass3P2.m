A = importdata("climategraph-1.txt");
t = A(:,1);
y = A(:,2);

scatter(t, y, 'red', 'filled');
xlabel('Year');
ylabel("Temperature({\circ}C)");
hold on;

%Vandermonde Matrix & degree of Freedom
m = 3;
V = zeros(length(t), m+1); 
for row = 1:length(t)
    v = t(row);
    V(row, 1) = 1.0;
    for col = 2:m+1
        V(row, col) = v^(col-1);
    end
end
    
AtA = V' * V;
Aty = V' * y;
coeff = flip(AtA \ Aty);

y_fit = polyval(coeff, t);
plot(t, y_fit, 'b-',linewidth = 2);

figure;
t_filtered = t(t <= 1980);
y_filtered = y(t <= 1980);

scatter(t_filtered, y_filtered, 'red', 'filled');
xlabel('Year');
ylabel("Temperature({\circ}C)");
hold on;

%Vandermonde Matrix & degree of Freedom
m_filtered = 3;
V_filtered = zeros(length(t_filtered), m_filtered+1); 
for row = 1:length(t_filtered)
    v = t_filtered(row);
    V_filtered(row, 1) = 1.0;
    for col = 2:m_filtered+1
        V_filtered(row, col) = v^(col-1);
    end
end
    
AtA_filtered = V_filtered' * V_filtered;
Aty_filtered = V_filtered' * y_filtered;
coeff_filtered = flip(AtA_filtered \ Aty_filtered);

y_fit = polyval(coeff_filtered, t_filtered);
plot(t_filtered, y_fit, 'b-',linewidth = 2);

%Prediction of 2040 
figure;
scatter(t, y, 'red', 'filled');
xlabel('Year');
ylabel("Temperature({\circ}C)");
hold on;

t_predict = 1880:2040;
y_predict = polyval(coeff, t_predict);

plot(t_predict, y_predict, 'b-', linewidth = 2);
future_2040 = polyval(coeff,2040);
plot(2040,future_2040, 'ro',markersize = 6,linewidth = 2);