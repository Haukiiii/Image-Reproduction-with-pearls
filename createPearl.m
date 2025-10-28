function [pearl] = createPearl(diameter)

imageSizeX = diameter;
imageSizeY = diameter;
[columnsInImage, rowsInImage] = meshgrid(1:imageSizeX, 1:imageSizeY);


centerXY = diameter/2;
outerRadius = diameter/2;
innerRadius = diameter/8;

array2D = (rowsInImage - centerXY).^2 + (columnsInImage - centerXY).^2;
ringPixels = array2D >= innerRadius.^2 & array2D <= outerRadius.^2;

ringPixels = ~ringPixels;

pearl = double(ringPixels);

end
