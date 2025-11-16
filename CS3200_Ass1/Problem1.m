phi = (1 + sqrt(5)) / 2;  
n = [100, 500, 800, 1100];  

figure;
for i = 1:length(n)
    r = (0:n(i)-1).^phi;
    theta = 2 * (0:n(i)-1) * (pi * phi);
    
    subplot(2,2,i);
    polarplot(theta, r, '.'); 
    title(['Sunflower Pattern with n = ', num2str(n(i))]);
end
