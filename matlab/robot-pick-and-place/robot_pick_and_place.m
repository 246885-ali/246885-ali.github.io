%% Given values
% Target Position in CS_0
q_0_A = [0.00378; 0.99991; -0.01196; -0.00277];
r_A =[-311.3221; -492.5572; 250.1998];
% Starting position in CS_0
x_B = [343.1835;-263.0444;223.6035;3.1402;0.0042;0.0476];
% ------------------------------------------------------------
% The script is executed via the "Skript ausführen" (execute script) button.
% You can check your solution for correctness and save it by clicking the "Senden" (submit) button.
% ------------------------------------------------------------
%% Please enter your solution here:
q = q_0_A(:);
q = q / norm(q);
w = q(1);
x = q(2);
y = q(3);
z = q(4);
R_0_A = [1-2*(y^2+z^2), 2*(x*y-w*z), 2*(x*z+w*y); 2*(x*y+w*z), 1-2*(x^2+z^2), 2*(y*z-w*x); 2*(x*z-w*y), 2*(y*z+w*x), 1-2*(x^2+y^2)];
alpha = x_B(4);
beta  = x_B(5);
gamma = x_B(6);
Rx = [1 0 0; 0 cos(alpha) -sin(alpha); 0 sin(alpha)  cos(alpha)];
Ry = [ cos(beta) 0 sin(beta); 0 1 0; -sin(beta) 0 cos(beta)];
Rz = [cos(gamma) -sin(gamma) 0; sin(gamma)  cos(gamma) 0; 0  0  1];
R_0_B = Rx * Ry * Rz;
r_B = x_B(1:3);
R_B_A = R_0_B.' * R_0_A;
r_B_A = R_0_B.' * (r_A(:) - r_B);
T_B_A = [R_B_A r_B_A; 0 0 0 1];

%% 3D Visualization of Coordinate Systems

figure('Color','w');
hold on;
grid on;
axis equal;
view(3);

% Positions in CS_0
P0 = [0; 0; 0];
PA = r_A(:);
PB = x_B(1:3);

% Coordinate systems
P = [P0 PA PB];

R = cat(3,eye(3),R_0_A,R_0_B);

L = 100; % Axis length in mm

for i = 1:3

    p = P(:,i);
    Ri = R(:,:,i);

    % X axis - Red
    quiver3(p(1),p(2),p(3), ...
        L*Ri(1,1),L*Ri(2,1),L*Ri(3,1), ...
        0,'r','LineWidth',2);

    % Y axis - Green
    quiver3(p(1),p(2),p(3), ...
        L*Ri(1,2),L*Ri(2,2),L*Ri(3,2), ...
        0,'g','LineWidth',2);

    % Z axis - Blue
    quiver3(p(1),p(2),p(3), ...
        L*Ri(1,3),L*Ri(2,3),L*Ri(3,3), ...
        0,'b','LineWidth',2);

end

% Connecting B to A
plot3([PB(1) PA(1)], ...
    [PB(2) PA(2)], ...
    [PB(3) PA(3)], ...
    'k--o','LineWidth',2);

text(P0(1),P0(2),P0(3),' CS0');
text(PA(1),PA(2),PA(3),' A');
text(PB(1),PB(2),PB(3),' B');

xlabel('X [mm]');
ylabel('Y [mm]');
zlabel('Z [mm]');

title('Robot Pick-and-Place: Coordinate Transformations');
% Improve coordinate labels
text(PA(1)+25, PA(2), PA(3)+25, ...
    'Target A', 'FontSize', 12, 'FontWeight', 'bold');

text(PB(1)+25, PB(2), PB(3)+25, ...
    'Start B', 'FontSize', 12, 'FontWeight', 'bold');

% Improve appearance
set(gcf, 'Position', [100 100 1100 700]);

% Save figure
exportgraphics(gcf, 'robot_pick_and_place.png', ...
    'Resolution', 300);