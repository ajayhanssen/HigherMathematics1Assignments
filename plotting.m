clear all
close all

x = [0:0.05:1];
y = [-2:0.2:2];

[xx, yy] = meshgrid(x,y);

zz = 1-xx.^2;

z = [0:0.05:1];

[X, Y, Z] = meshgrid(x,y,z);
Fx = X.*Y;
Fy = Y.*Z;
Fz = X.*Z;

RGB = orderedcolors("glow");
c = 5;
surf(xx,yy,zz)
hold on
lwidth = 5;
fsize = 15;
plot3(1*ones(1,length(x)), y, 0*ones(1,length(x)), LineWidth=lwidth, Color=RGB(c,:))
text(0.5, 2, 1-0.5^2+0.1, '$P_2$', 'Interpreter', 'latex', 'FontSize', fsize)
plot3(x, 2*ones(1,length(y)), 1-x.^2, LineWidth=lwidth, Color=RGB(c,:))
text(0, 0, 1.1, '$P_3$', 'Interpreter', 'latex', 'FontSize', fsize)
plot3(0*ones(1,length(x)), y, 1*ones(1,length(x)), LineWidth=lwidth, Color=RGB(c,:))
text(0.5, -2, 1-0.5^2+0.1, '$P_4$', 'Interpreter', 'latex', 'FontSize', fsize)
plot3(x, -2*ones(1,length(y)), 1-x.^2, LineWidth=lwidth, Color=RGB(c,:))
text(1, 0, 0+0.1, '$P_1$', 'Interpreter', 'latex', 'FontSize', fsize)

%quiver3(X, Y, Z, Fx, Fy, Fz, 0.5, 'AutoScale','on', 'Color', RGB(1,:))

lsize = 15
xlabel('x', 'Interpreter', 'latex', 'FontSize', lsize)
ylabel('y', 'Interpreter', 'latex', 'FontSize', lsize)
zlabel('z', 'Interpreter', 'latex', 'FontSize', lsize)