materials_data;
RhSi_D_Fermi =0.5*(0.0086273); %see RhSi_D.dat
RhSi_K_Fermi =0.5*(1910.3); %see RhSi_K.dat
RhSi_G_Fermi = 0.25*(12.9411); %see RhSi_G.dat

for n =1:length(materials_name)
material_name = materials_name(n);

responses_file = append(material_name , "_responses.dat");
M = importdata(responses_file);

responses_data = M.data;


K_data_Fermi = 0.5*responses_data(101,3);
G_data_Fermi = 0.25*responses_data(101,6);
D_data_Fermi = 0.5*responses_data(101,5);
V_data_Fermi = V_Fermi_list(n); 

 E0_c_E = 1e9*abs(V_data_Fermi/D_data_Fermi);
 E0_c_B = 1e9*abs(K_data_Fermi/G_data_Fermi);


if strcmp('BeAu',material_name)
  scatter(E0_c_E, E0_c_B, 200,'pentagram','r','filled')
 text(E0_c_E, E0_c_B, material_name, 'Vert','bottom', 'Horiz','left', 'FontSize',12)
 hold on
elseif strcmp('RhSi',material_name)
 E0_c_E = 1e9*abs(V_data_Fermi/RhSi_D_Fermi);
 E0_c_B = 1e9*abs(RhSi_K_Fermi/RhSi_G_Fermi);

 scatter(E0_c_E, E0_c_B, 200,'pentagram','k','filled')
 text(E0_c_E, E0_c_B, material_name, 'Vert','bottom', 'Horiz','left', 'FontSize',12)
 hold on

else
 scatter(E0_c_E, E0_c_B, 80,'d','filled')
 text(E0_c_E, E0_c_B, material_name, 'Vert','bottom', 'Horiz','left', 'FontSize',10)
 hold on
end


end


xlabel('$E_{0_{c}} ^{E} (\frac{V}{m})$','interpreter','latex','FontSize', 25)
ylabel('$E_{0_{c}} ^{B} (\frac{V}{m})$','interpreter','latex','FontSize', 25)
set(gca,'xscale','log')
set(gca,'yscale','log')
box on