material = 'RhSi';
Ef =     17.9723;


%constants%%%%%%%%%%%%%
ec = 1.60217662e-19;
hbar = 6.582119569e-16;
tau = 1e-12;
muB = 9.274e-4;
%%%%%%%%%%%%%%%%%%%%%%%
D_file = append(material,'_D_2000.dat');
D_data = load(D_file);

K_file = append(material,'_K_2000.dat');
K_data = load(K_file);

G_file = append(material,'_G_2000.dat');
G_data = load(G_file);

energy_D = D_data(:,1) - Ef;
energy_K = K_data(:,1) - Ef;
energy_G = G_data(:,1) - Ef;

for n = 2:10
 if n == 2
D_component = 0.5*hbar^2*D_data(:,n)/(ec*tau);
plot(D_component,energy_D,'b','LineWidth', 1.5)  
% elseif n==6
% % D_component = 0.5*D_data(:,n);
% % plot(energy_D,D_component,'--g','LineWidth', 1.5)
% % hold on
% % elseif n==10
% % D_component = 0.5*D_data(:,n);
% % plot(energy_D,D_component,'r','LineWidth', 1.5)
% % hold on
% % else
% % D_component = 0.5*D_data(:,n);
% % plot(energy_D,D_component,'LineWidth', 1.5)
% % hold on
end
end
% 
 ylabel('$E - E_F (eV)$','interpreter','latex','FontSize',25)
 xlabel('$D$','interpreter','latex','FontSize',25)
xline(0,'--k','LineWidth',1)
  yline(0,'--k','LineWidth',1)
 yline(0.0844872 ,'--b','LineWidth',1)
 yline(-.436281 ,'--r','LineWidth',1)
 ylim([-1 0.5])
% % legend('ij = xx','ij = xy','ij = xz','ij = yx','ij = yy','ij = yz','ij = zx','ij = zy','ij = zz','','','FontSize',12)
% 
% for n = 2:10
% if n == 2
% K_component = 0.5*muB*K_data(:,n)/(100*tau);
% K_component = 100*hbar*K_component/muB;
% plot(K_component,energy_K,'r','LineWidth', 1.5)
% % % % hold on
% % % % elseif n==6
% % % % K_component = 0.5*K_data(:,n);
% % % % plot(energy_K,K_component,'--g','LineWidth', 1.5)
% % % % hold on
% % % % elseif n==10
% % % % K_component = 0.5*K_data(:,n);
% % % % plot(energy_K,K_component,'r','LineWidth', 1.5)
% % % % hold on
% % % % else
% % % % K_component = 0.5*K_data(:,n);
% % % % plot(energy_K,K_component,'LineWidth', 1.5)
% %  ylim([-1 0.5])
% % % % % hold on
% end
% end
% yline(0.0844872 ,'--b','LineWidth',1)
% yline(-.436281 ,'--r','LineWidth',1)
% % 
% 
% xlabel('$E - E_F (eV)$','interpreter','latex','FontSize',25)
% xlabel('$K(\mu _B nm^-2)$','interpreter','latex','FontSize',25)
% xline(0,'--k','LineWidth',1)
% yline(0,'--k','LineWidth',1)
% legend('ij = xx','ij = xy','ij = xz','ij = yx','ij = yy','ij = yz','ij = zx','ij = zy','ij = zz','','','FontSize',14)

% 
%  for n = 2:10
% if n == 2
% G_component = muB*hbar*0.25*G_data(:,n)/(10*tau);
% G_component = 10*G_component/muB;
% plot(G_component,energy_G,'Color',[0 0.5 0],'LineWidth', 1.5)
% % % hold on
% % % elseif n==6
% % % G_component = 0.25*G_data(:,n);
% % % plot(energy_G,G_component,'--g','LineWidth', 1.5)
% % % hold on
% % % elseif n==10
% % % G_component = 0.25*G_data(:,n);
% % % plot(energy_G,G_component,'r','LineWidth', 1.5)
% % % hold on
% % % else
% % % G_component = 0.25*G_data(:,n);
% % % plot(energy_G,G_component,'LineWidth', 1.5)
% % % hold on
% end
%  end
% % % % 
% yline(0.0844872 ,'--b','LineWidth',1)
% yline(-.436281 ,'--r','LineWidth',1)
%  ylim([-1 0.5])
% % xlabel('$E - E_F (eV)$','interpreter','latex','FontSize',25)
%  xlabel('$G$','interpreter','latex','FontSize',25)
% % % xline(0,'--k','LineWidth',1)
% %  yline(0,'--k','LineWidth',1)
% % % legend('ij = xx','ij = xy','ij = xz','ij = yx','ij = yy','ij = yz','ij = zx','ij = zy','ij = zz','','','FontSize',14)
% % % 
% % xlim([-1 1])
