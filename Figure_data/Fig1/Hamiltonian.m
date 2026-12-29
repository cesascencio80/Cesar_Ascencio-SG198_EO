function [H_W, numwann] = Hamiltonian(kpts)
%8-band model for RhSi(SG-198)
kx = kpts(1);ky = kpts(2);kz = kpts(3); 

%parameters-------------------
v1 = 0.55; vp = -0.76;
% vr1 =0; vr2 = 0; vr3 = 0;
% vs1 = 0; vs2 = 0; vs3 = 0;
vr1 =0; vr2 = -0.03; vr3 = 0.01;
vs1 = -0.04; vs2 = 0; vs3 = 0;
v2 = 0.16;
tnn = 1;
tnnn = 1;

%--Pauli matrices (orbital)--------------
tau_0 = [1 0; 0 1];
tau_x = [0 1; 1 0];
tau_y = [0 -1i; 1i 0];
tau_z = [1 0; 0 -1];

mu_0 = tau_0;
mu_x = tau_x;
mu_y = tau_y;
mu_z = tau_z;

%--Pauli matrices (spin)--------------

sigma_0 = tau_0;
sigma_x = tau_x;
sigma_y = tau_y;
sigma_z = tau_z;

%-----------------------------Bloch Hamiltonians------------------------------------
H1 = tnn*v1*(cos(kx/2)*cos(ky/2)*kron(tau_x,kron(mu_0,sigma_0)) +  cos(ky/2)*cos(kz/2)*kron(tau_x,kron(mu_x,sigma_0)) +  cos(kz/2)*cos(kx/2)*kron(tau_0,kron(mu_x,sigma_0)));
H2 = tnn*vp*(cos(kx/2)*sin(ky/2)*kron(tau_y,kron(mu_z,sigma_0)) +  cos(ky/2)*sin(kz/2)*kron(tau_y,kron(mu_x,sigma_0)) +  cos(kz/2)*sin(kx/2)*kron(tau_0,kron(mu_y,sigma_0)));
H3 =  vr1*(cos(kx/2)*cos(ky/2)*kron(tau_y,kron(mu_z,sigma_y)) +  cos(ky/2)*cos(kz/2)*kron(tau_y,kron(mu_x,sigma_z)) +  cos(kz/2)*cos(kx/2)*kron(tau_0,kron(mu_y,sigma_x)));
H4 =  vr2*(cos(kx/2)*cos(ky/2)*kron(tau_y,kron(mu_0,sigma_z)) +  cos(ky/2)*cos(kz/2)*kron(tau_x,kron(mu_y,sigma_x)) +  cos(kz/2)*cos(kx/2)*kron(tau_z,kron(mu_y,sigma_y)));
H5 =  vr3*(sin(kx/2)*sin(ky/2)*kron(tau_y,kron(mu_z,sigma_x)) +  sin(ky/2)*sin(kz/2)*kron(tau_y,kron(mu_x,sigma_y)) +  sin(kz/2)*sin(kx/2)*kron(tau_0,kron(mu_y,sigma_z)));
H6 = vs1*(sin(kx/2)*cos(ky/2)*kron(tau_x,kron(mu_0,sigma_x)) +  sin(ky/2)*cos(kz/2)*kron(tau_x,kron(mu_x,sigma_y)) +  sin(kz/2)*cos(kx/2)*kron(tau_0,kron(mu_x,sigma_z)));
H7 = vs2*(cos(kx/2)*sin(ky/2)*kron(tau_x,kron(mu_0,sigma_y)) +  cos(ky/2)*sin(kz/2)*kron(tau_x,kron(mu_x,sigma_z)) +  cos(kz/2)*sin(kx/2)*kron(tau_0,kron(mu_x,sigma_x)));
H8 = vs3*(cos(kx/2)*sin(ky/2)*kron(tau_x,kron(mu_z,sigma_z)) +  cos(ky/2)*sin(kz/2)*kron(tau_y,kron(mu_y,sigma_x)) +  cos(kz/2)*sin(kx/2)*kron(tau_z,kron(mu_x,sigma_y)));
H9 = tnnn*v2*(cos(kx) + cos(ky) + cos(kz))*kron(tau_0,kron(mu_0,sigma_0));

%-----------Final Hamiltonian---------------------------------

H_W = H1 + H2 + H3 + H4 + H5 + H6 + H7 + H8 + H9;

numwann = size(H_W, 1);
end
