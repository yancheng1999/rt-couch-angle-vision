close all;clear all;clc;

   a = imread('D:\天津病人数据2021.5.6\111\111\base2.bmp');
 b = imread('D:\天津病人数据2021.5.6\111\111\new2.bmp');



 [img1 img2]=mianzaoerzhihua(a,b);

 figure, imshowpair(img1,img2,'montage');title('二值图');

% medfilt2
% K1=medfilt2(img1,[15 15]); 
% K2=medfilt2(img2,[15 15]); 
% figure, imshowpair(K1,K2,'montage');
  se=strel('square',15); %开闭运算
%  se=strel('disk',15,8); %开闭运算
  Aa=imdilate(img1,se);%图像A1被结构元素B膨胀
 Bb=imdilate(img2,se);
figure, imshowpair(Aa,Bb,'montage');title('膨胀');

se1=strel('square',5); %开闭运算
  Aa2=imclose(Aa,se1);%图像A1被结构元素B膨胀
 Bb2=imclose(Bb,se1);
figure, imshowpair(Aa2,Bb2,'montage');title('闭运算');%开闭运算尺寸，其实这里可以考虑不用开闭运算

Aa3=~Aa2;Bb3=~Bb2;
figure, imshowpair(Aa3,Bb3,'montage');title('反色');

Aa4 = imclearborder(Aa3,8);
Bb4 = imclearborder(Bb3,8);
figure, imshowpair(Aa4,Bb4,'montage');

Aa5=~Aa4;Bb5=~Bb4;
Aa6 = imclearborder(Aa5,8);
Bb6 = imclearborder(Bb5,8);
figure, imshowpair(Aa6,Bb6,'montage');title('结果');%不断正反变换，去边可实现
[plot_y1,plot_x1] = zxjs(Aa6)
[plot_y2,plot_x2] = zxjs(Bb6)
% plot_x1=1200-plot_x1;%这里为了纵坐标转换
% plot_x2=1200-plot_x2;
zx=polyfit([plot_y1(1),plot_y1(2)],[plot_x1(1),plot_x1(2)],1);
x=1:1600;
y=polyval(zx,x);
% figure,plot(x,y);
% figure,imshow(Aa6)
% hold on
% plot(x,y);
du=atan(zx(1));
du1=rad2deg(du);

% figure,subplot(1,2,1),imshow(Aa2);
% hold on 
% plot(x,y);
% subplot(1,2,2),imshow(Bb2)
% hold on 
% plot(x,y2);

zx2=polyfit([plot_y2(1),plot_y2(2)],[plot_x2(1),plot_x2(2)],1);
% x=1:1600;
y2=polyval(zx2,x);
% figure,plot(x,y2);
% figure,imshow(Bb6)
% hold on
% plot(x,y2);
du2=atan(zx2(1));
du2=rad2deg(du2);
 jiaodu=-(du2-du1)


figure,subplot(1,3,1),imshow(a);
hold on 
plot(x,y,'LineWidth',2,'Color','r');
subplot(1,3,2),imshow(b)
hold on 
plot(x,y2,'LineWidth',2,'Color','g');
subplot(1,3,3),plot(x,1200-y,'LineWidth',2,'Color','r');
hold on
plot(x,1200-y2,'LineWidth',2,'Color','g');

plot_y2(1)-plot_y1(1)
(1200-plot_x2(1))-(1200-plot_x1(1))


plot_y2(2)-plot_y1(2)
(1200-plot_x2(2))-(1200-plot_x1(2))
legend('Slope before rotation', 'Slope after rotation');