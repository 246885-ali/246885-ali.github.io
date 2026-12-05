% Target position in CS_A
r_B = [-648.9830; 244.9133; 0];
% Orientation from CS_B to CS_A
phi_B=[0.0021;-0.0238;0.9997;3.1403];
% ------------------------------------------------------------
% The script is executed via the "Skript ausführen" (execute script) button.
% You can check your solution for correctness and save it by clicking the "Senden" (submit) button.
% ------------------------------------------------------------
%% Please enter your solution here:

% Rotation matrix from Axis-Angle
u = phi_B(1:3);
u = u / norm(u);
theta = phi_B(4);
S = [0 -u(3) u(2); u(3) 0 -u(1); -u(2) u(1) 0];
R_A_B = eye(3)*cos(theta) ...
    + (1-cos(theta))*(u*u.') ...
    + sin(theta)*S;

% Homogeneous Transformation
T_A_B = [R_A_B r_B; 0 0 0 1];

% Additional rotation of 90 degrees around Z_B
Rz90 = [0 -1 0; 1  0 0; 0  0 1];
R_A_B_star = R_A_B * Rz90;
T_A_B_star = [R_A_B_star r_B; 0 0 0 1];


%% 3D Visualization - Robot Pick-and-Place CE 1c

figure('Color','w','Name','Robot Axis-Angle Rotation');
hold on;
grid on;
axis equal;
view(3);

xlabel('X_A (mm)');
ylabel('Y_A (mm)');
zlabel('Z_A (mm)');
title('Robot Pick-and-Place - Rotation around Z_B');

% Coordinate system A (reference)
p_A = [0; 0; 0];
R_A = eye(3);

% Coordinate system B (original orientation)
p_B = T_A_B(1:3,4);
R_B = T_A_B(1:3,1:3);

% Coordinate system B* (after 90 degree rotation)
p_Bstar = T_A_B_star(1:3,4);
R_Bstar = T_A_B_star(1:3,1:3);

% Axis length in mm
L = 100;

% Axis colors: X = red, Y = green, Z = blue
colors = [1 0 0;
    0 0.6 0;
    0 0 1];

% Draw reference coordinate system A
for i = 1:3
    quiver3(p_A(1),p_A(2),p_A(3), ...
        L*R_A(1,i),L*R_A(2,i),L*R_A(3,i), ...
        0,'Color',colors(i,:),'LineWidth',2);
end

% Draw original coordinate system B
for i = 1:3
    quiver3(p_B(1),p_B(2),p_B(3), ...
        L*R_B(1,i),L*R_B(2,i),L*R_B(3,i), ...
        0,'Color',colors(i,:),'LineWidth',2);
end

% Draw rotated coordinate system B* (dashed axes)
for i = 1:3
    endpoint = p_Bstar + L*R_Bstar(:,i);

    plot3([p_Bstar(1), endpoint(1)], ...
        [p_Bstar(2), endpoint(2)], ...
        [p_Bstar(3), endpoint(3)], ...
        '--','Color',colors(i,:),'LineWidth',2);
end

% Mark reference and container positions
plot3(p_A(1),p_A(2),p_A(3), ...
    'ko','MarkerFaceColor','k','MarkerSize',7);

plot3(p_B(1),p_B(2),p_B(3), ...
    'mo','MarkerFaceColor','m','MarkerSize',7);

% Connect A and B
plot3([p_A(1),p_B(1)], ...
    [p_A(2),p_B(2)], ...
    [p_A(3),p_B(3)], ...
    'k:','LineWidth',1.5);

% Coordinate system labels
text(p_A(1),p_A(2),p_A(3), ...
    '  CS_A','FontSize',11,'FontWeight','bold');

text(p_B(1),p_B(2),p_B(3), ...
    '  CS_B / CS_B*','FontSize',11,'FontWeight','bold');

hold off;
rotate3d on;
