function drawVanderWelPlane_v2(ax)
n = 400;
x = linspace(0,1,n);
y = linspace(0,1,n);
[Xg,Yg] = meshgrid(x,y);

allowed = Yg <= Xg;

diskyRadius = 0.4;
distToCorner = sqrt((Xg-1).^2 + Yg.^2);
isDisky = allowed & (distToCorner <= diskyRadius);

arcMidX = 1 - diskyRadius*cosd(45);
arcMidY = diskyRadius*sind(45);

p1 = [0.5, 0.5];
p2 = [arcMidX, arcMidY];
slope = (p2(2)-p1(2)) / (p2(1)-p1(1));
intercept = p1(2) - slope*p1(1);
lineY = slope*Xg + intercept;

remainder = allowed & ~isDisky;
isElongated = remainder & (Yg < lineY);
isSpheroidal = remainder & (Yg >= lineY);

region = nan(size(Xg));
region(isDisky) = 0;
region(isElongated) = 1;
region(isSpheroidal) = 2;

colorsRGB = [0.65 0.80 0.90; ...
    0.98 0.62 0.62; ...
    0.70 0.87 0.60];

RGB = ones(n,n,3);
for k = 1:3
    mask = (region == (k-1));
    for c = 1:3
        layer = RGB(:,:,c);
        layer(mask) = colorsRGB(k,c);
        RGB(:,:,c) = layer;
    end
end

im = image(ax,'XData',[0 1],'YData',[0 1],'CData',RGB, ...
    'AlphaData',0.4*double(allowed));
set(ax,'YDir','normal');
uistack(im,'bottom');

hold(ax,'on');
plot(ax,[0 1],[0 1],'-','Color',[0.45 0.45 0.45], ...
    'LineWidth',1.2,'HandleVisibility','off');

text(ax,0.88,0.12,'Disky','FontSize',11,'Color',[0.15 0.15 0.15],'HorizontalAlignment','center');
text(ax,0.30,0.10,'Elongated','FontSize',11,'Color',[0.15 0.15 0.15],'HorizontalAlignment','center');
text(ax,0.55,0.65,'Spheroidal','FontSize',11,'Color',[0.15 0.15 0.15],'HorizontalAlignment','center');
end