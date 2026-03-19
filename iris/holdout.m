% --- Phần 3: Phương pháp đánh giá hold-out cross validation 30:70 ---
clear all
close all

% Tải bộ dữ liệu Iris
load fisheriris;
data = meas; % Đặc trưng của hoa Iris (150 mẫu, 4 đặc trưng)
labels = species; % Nhãn của hoa Iris (setosa, versicolor, virginica)

% Số lượng mẫu
numSamples = length(labels);

% Xác định tỷ lệ chia dữ liệu
trainRatio = 0.7; % 70% cho tập huấn luyện
testRatio = 0.3;   % 30% cho tập kiểm thử

% Tạo chỉ số ngẫu nhiên để chia dữ liệu
rng(0); % Đặt seed cho tính ngẫu nhiên
indices = randperm(numSamples); % Chỉ số ngẫu nhiên cho các mẫu

% Chia dữ liệu
numTrainSamples = floor(trainRatio * numSamples); % Số mẫu trong tập huấn luyện
trainIdx = indices(1:numTrainSamples); % Chỉ số cho tập huấn luyện
testIdx = indices(numTrainSamples+1:end); % Chỉ số cho tập kiểm thử

dataTrain = data(trainIdx, :); % Tập huấn luyện
labelsTrain = labels(trainIdx); % Nhãn tập huấn luyện

dataTest = data(testIdx, :); % Tập kiểm thử
labelsTest = labels(testIdx); % Nhãn tập kiểm thử

% Khởi tạo bộ đếm cho số lượng đúng và sai
correct = 0;
incorrect = 0;

disp('Bắt đầu quá trình Hold-Out Cross-Validation...');

% Kiểm thử từng mẫu trong tập kiểm thử
for ix = 1:length(labelsTest)
    testSample = dataTest(ix, :);
    
    % Tính khoảng cách từ mẫu kiểm thử đến tất cả các mẫu huấn luyện
    dist = zeros(1, length(labelsTrain));
    for jx = 1:length(labelsTrain)
        trainSample = dataTrain(jx, :);
        dist(jx) = sum(abs(testSample - trainSample)); % Khoảng cách Manhattan
    end
    
    % Tìm mẫu huấn luyện gần nhất (nearest neighbor)
    [~, index] = min(dist);
    
    % Kiểm tra dự đoán có đúng không
    if strcmp(labelsTest(ix), labelsTrain(index))
        correct = correct + 1; % Đúng
    else
        incorrect = incorrect + 1; % Sai
    end
end

% Tính và hiển thị độ chính xác
Accuracy = correct / length(labelsTest);
fprintf("Số mẫu nhận diện sai = %d, Số mẫu nhận diện đúng = %d, Độ chính xác = %.2f%%\n", ...
    incorrect, correct, Accuracy * 100);
