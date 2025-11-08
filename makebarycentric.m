clear all
close all

% TO DO: finish 'makeSummary' to convert mass to opinion triple

triple = [0.2 0.7 0.1];

phi = 0;
p = [0 0]';
r = 3.5;

top = [0, 1]';
left = [-sqrt(3)/2, -1/2]';
right = [sqrt(3)/2,  -1/2]';
vertices = [top left right; 1, 1, 1];

R = [cos(phi), -sin(phi); sin(phi), cos(phi)];
T = [r*R p; 0 0 1];

vertices = T*vertices;
pshape = polyshape(vertices(1,:),vertices(2,:));

plot(p(1),p(2),'xk');
hold on
pg = plot(pshape);
pg.FaceColor = [1 1 1];
pg.LineWidth = 1;
axis equal
axis off
% axis square
gca = gca;
gca.XAxisLocation = 'origin';
gca.YAxisLocation = 'origin';

a = sqrt(3);
h = 3/2;

pos = triple(1)*h;
neg = triple(2)*h;
unc = triple(3)*h;

d = a*(1 - unc/h);

neg_d = neg*2/sqrt(3);
pos_d = pos*2/sqrt(3);

neg_dd = neg*sqrt(3)/2;
pos_dd = pos*sqrt(3)/2;

point = [neg_d - d/2; unc - 1/2];
point_neg = point + [-neg_dd, neg/2]';
point_pos = point + [pos_dd, pos/2]';
point_unc = point + [0, -unc]';

temp = T*[point point_neg point_pos point_unc; 1 1 1 1];

% w = 1.5;
plot(temp(1,1),temp(2,1),'ok','MarkerFaceColor','black'); %point
plot([temp(1,2) temp(1,1)],[temp(2,2) temp(2,1)],'-k'); %line
plot([temp(1,3) temp(1,1)],[temp(2,3) temp(2,1)],'-k'); %line
plot([temp(1,4) temp(1,1)],[temp(2,4) temp(2,1)],'-k'); % line
