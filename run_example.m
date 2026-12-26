% Gap map of a GaAs-like / LiNbO3 stack and its electro-optic tuning.
clear; close all; n1 = 3.45; n2 = 2.208; r33 = 30.8e-12; fl = linspace(0.02,0.98,97); figure('Color','w','Position',[100 100 950 380]); subplot(1,2,1); hold on;
for m = 1:4
    lo = zeros(size(fl)); hi = lo; for i = 1:numel(fl), g = bragg_gaps(n1,n2,fl(i),inf,m); lo(i) = g(m,2); hi(i) = g(m,3); end
    patch([fl fliplr(fl)],[lo fliplr(hi)],m,'EdgeColor','none','FaceAlpha',0.8);
end
xlabel('width of the high-index layer / a'); ylabel('a / \lambda'); title('stop bands, orders 1-4'); grid on; box on;
E = linspace(50e6,410e6,19); w = zeros(3,19); for i = 1:19, g = bragg_gaps(n1,pockels_index(n2,r33,E(i)),0.61,inf,3); w(:,i) = g(:,4); end
subplot(1,2,2); plot(E/1e6,100*(w./w(:,1)-1),'LineWidth',1.4); grid on; xlabel('field (V/\mum)'); ylabel('change of relative gap width (%)'); legend('gap 1','gap 2','gap 3','Location','best'); saveas(gcf,'example.png');
g = bragg_gaps(n1,n2,0.61,inf,3); fprintf('gap %d: %.4f - %.4f, width/midgap %.4f\n',g.');
