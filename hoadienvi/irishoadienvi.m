% Load dữ liệu Iris
load fisheriris

% Gán tên loài hoa vào biến loại
species = categorical(species);

% Tạo các chỉ mục cho từng loài hoa (lấy đủ 50 chấm mỗi loài)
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

