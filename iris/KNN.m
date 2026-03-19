% --- Phần 1: Vẽ biểu đồ phân phối các đặc trưng của loài hoa Iris ---

% Load dữ liệu Iris
load fisheriris

% Gán tên loài hoa vào biến loại
species = categorical(species);

% Tạo các chỉ mục cho từng loài hoa 
idxSetosa = find(species == 'setosa', 50); % 50 điểm Setosa
idxVersicolor = find(species == 'versicolor', 50); % 50 điểm Versicolor
idxVirginica = find(species == 'virginica', 50); % 50 điểm Virginica

% Thiết lập figure với subplot 2x3 (2 hàng, 3 cột)
figure;

% 1. Sepal Length và Sepal Width
subplot(2,3,1);
x = meas(:, 1); % Sepal Length
y = meas(:, 2); % Sepal Width
scatter(x(idxSetosa), y(idxSetosa), 'r', 'filled'); hold on;
scatter(x(idxVersicolor), y(idxVersicolor), 'g', 'filled');
scatter(x(idxVirginica), y(idxVirginica), 'b', 'filled');
xlabel('Sepal Length');
ylabel('Sepal Width');
title('Sepal Length vs Sepal Width');
legend('Setosa', 'Versicolor', 'Virginica');  % Bảng chú thích
grid on;

% 2. Sepal Length và Petal Length
subplot(2,3,2);
x = meas(:, 1); % Sepal Length
y = meas(:, 3); % Petal Length
scatter(x(idxSetosa), y(idxSetosa), 'r', 'filled'); hold on;
scatter(x(idxVersicolor), y(idxVersicolor), 'g', 'filled');
scatter(x(idxVirginica), y(idxVirginica), 'b', 'filled');
xlabel('Sepal Length');
ylabel('Petal Length');
title('Sepal Length vs Petal Length');
grid on;

% 3. Sepal Length và Petal Width
subplot(2,3,3);
x = meas(:, 1); % Sepal Length
y = meas(:, 4); % Petal Width
scatter(x(idxSetosa), y(idxSetosa), 'r', 'filled'); hold on;
scatter(x(idxVersicolor), y(idxVersicolor), 'g', 'filled');
scatter(x(idxVirginica), y(idxVirginica), 'b', 'filled');
xlabel('Sepal Length');
ylabel('Petal Width');
title('Sepal Length vs Petal Width');
grid on;

% 4. Sepal Width và Petal Length
subplot(2,3,4);
x = meas(:, 2); % Sepal Width
y = meas(:, 3); % Petal Length
scatter(x(idxSetosa), y(idxSetosa), 'r', 'filled'); hold on;
scatter(x(idxVersicolor), y(idxVersicolor), 'g', 'filled');
scatter(x(idxVirginica), y(idxVirginica), 'b', 'filled');
xlabel('Sepal Width');
ylabel('Petal Length');
title('Sepal Width vs Petal Length');
grid on;

% 5. Sepal Width và Petal Width
subplot(2,3,5);
x = meas(:, 2); % Sepal Width
y = meas(:, 4); % Petal Width
scatter(x(idxSetosa), y(idxSetosa), 'r', 'filled'); hold on;
scatter(x(idxVersicolor), y(idxVersicolor), 'g', 'filled');
scatter(x(idxVirginica), y(idxVirginica), 'b', 'filled');
xlabel('Sepal Width');
ylabel('Petal Width');
title('Sepal Width vs Petal Width');
grid on;

% 6. Petal Length và Petal Width
subplot(2,3,6);
x = meas(:, 3); % Petal Length
y = meas(:, 4); % Petal Width
scatter(x(idxSetosa), y(idxSetosa), 'r', 'filled'); hold on;
scatter(x(idxVersicolor), y(idxVersicolor), 'g', 'filled');
scatter(x(idxVirginica), y(idxVirginica), 'b', 'filled');
xlabel('Petal Length');
ylabel('Petal Width');
title('Petal Length vs Petal Width');
grid on;

% Thiết lập toàn bộ hình ảnh
sgtitle('Phân phối loài hoa Iris theo các cặp đặc trưng');



% --- Phần 2: Thuật toán K-Nearest Neighbors (KNN) ---

clc
x = meas(:, 3); % Petal Length
y = meas(:, 4); % Petal Width

% Chuyển đổi species từ categorical sang cell array để xử lý
c = cellstr(species); 

output = [];
m = c;

k = input('Enter the k value: ');
ersa = input('Enter number of test datapoints: ');

for i = 1:ersa
    a = input('Enter the first parameter value of the test: ');
    b = input('Enter the second parameter value of the test: ');
    distance = [];

    % Tính khoảng cách từ điểm kiểm tra đến các điểm trong tập dữ liệu
    for j = 1:length(x)
        e = sqrt((x(j) - a)^2 + (y(j) - b)^2);
        distance = [distance e];
    end
    
    % Sắp xếp khoảng cách và loài tương ứng
    for j = 1:length(distance)
        for l = 1:(length(distance) - j)
            if (distance(l) > distance(l + 1))
                % Đổi khoảng cách
                temp = distance(l);
                distance(l) = distance(l + 1);
                distance(l + 1) = temp;
                
                % Đổi loài
                gemp = c{l};
                c{l} = c{l + 1};
                c{l + 1} = gemp;
            end
        end
    end
    
    % Lấy K loài gần nhất
    classy = {};
    for j = 1:k
        classy{j} = c{j};
    end
    
    % Hiển thị kết quả
    tabulate(classy);
    classy = string(classy);
    c = m; % Khôi phục lại c cho lần tiếp theo
end
