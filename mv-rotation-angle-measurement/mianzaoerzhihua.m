function  [img1 img2]=mianzaoerzhihua(a1,b1)

A=a1;
if ndims(A)==3
A=rgb2gray(A);
else
end
A = im2double(A);
% imshow(A, []);

B=b1;
if ndims(B)==3
B=rgb2gray(B);
else
end
B = im2double(B);
% imshow(B,[]);


%ksize = 15; h=fspecial('gauss',  ksize,80);
h=fspecial('laplacian',0.8);

J = conv2(A, h, 'same');%以h为卷积核对I进行卷积，返回与I相同大小的中心部分
J2 = conv2(B, h, 'same');%以h为卷积核对I进行卷积，返回与I相同大小的中心部分


K = A - J;
K2 = B - J2;
figure, imshowpair(J,J2,'montage');title('拉普拉斯算子');
figure, imshowpair(J,J2,'montage');title('拉普拉斯算子');
figure, imshowpair(K,K2,'montage');title('差分');

K1 = im2uint8( mat2gray(K));%归一化到0和之间
K21 = im2uint8( mat2gray(K2));%归一化到0和之间
figure, imshowpair(K1,K21,'montage');

% figure, imshow(K1);
% histogram(K1);%直方图
%
I1 = imadjust(K1,stretchlim(K1),[0,1]);%figure;imshow(I1);
I2 = imadjust(K21,stretchlim(K21),[0,1]);%figure;imshow(I1);
figure, imshowpair(I1,I1,'montage');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%16 卷积
h1=[0 0 1 0 0;0 1 2 1 0;1 2 16 2 1;0 1 2 1 0;0 0 1 0 0];
J1 = conv2(I1, h1, 'same');
J21 = conv2(I2, h1, 'same');

JJ1 = im2uint8( mat2gray(J1));%归一化到0和之间
JJ2= im2uint8( mat2gray(J21));%归一化到0和之间
figure, imshowpair(JJ1,JJ2,'montage');title('频域滤波');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
levela = graythresh(K1);
levelb = graythresh(K21);

Ka2=imbinarize(JJ1,levela);%二值分割
Kb2=imbinarize(JJ2,levelb);%二值分割

%%%%%%%%%%%%%%%%%这里仅仅为测试转C语言代码
% thresh1 = multithresh(JJ1,2);
% thresh2 = multithresh(JJ2,2);
%  Ka2=imquantize(JJ1,thresh1);%二值分割
% Kb2=imquantize(JJ2,thresh2);%二值分割
%%%%%%%%%%%%%%%%%这里仅仅为测试转C语言代码


BWa2 = bwareaopen(Ka2,28000,8);
BWb2 = bwareaopen(Kb2,28000,8);
% BWa2 = bwareafilt(BWa2,1);
% BWb2 = bwareafilt(BWb2,1);

% BWa2 = imclearborder(BWa2,8);
% BWb2 = imclearborder(BWb2,8);



% figure, imshowpair(BWa2,BWb2,'montage');

% figure,imshow(BW2);figure,imshow(BW2);
bwa3=~BWa2;
bwb3=~BWb2;
figure, imshowpair(bwa3,bwb3,'montage');%反色操作

% figure,imshow(bw3);
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
se=strel('square',4); %开闭运算默认为2


fao=imopen(bwa3,se);fa2=imclose(fao,se);
fbo=imopen(bwb3,se);fb2=imclose(fbo,se);
figure, imshowpair(fa2,fb2,'montage');%title('开运算');

% figure,imshow(f2,[])
fa3 = im2uint8( mat2gray(fa2));%归一化到0和之间
fb3 = im2uint8( mat2gray(fb2));%归一化到0和之间
figure, imshowpair(fa3,fb3,'montage');
img1=fa3;
img2=fb3;

img1 = imclearborder(img1,8);
img2 = imclearborder(img2,8);
figure, imshowpair(img1,img2,'montage');


