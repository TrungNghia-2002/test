% --- Phần 5: Phương pháp đánh giá LOOCV ---
clear all
close all

% Tải bộ dữ liệu Iris
load fisheriris;
data = meas; % Đặc trưng của hoa Iris (150 mẫu, 4 đặc trưng)
labels = species; % Nhãn của hoa Iris (setosa, versicolor, virginica)

% Số lượng mẫu
numSamples = length(labels);
correct = 0; % Bộ đếm số mẫu đúng
incorrect = 0; % Bộ đếm số mẫu sai

disp('Bắt đầu quá trình Leave-One-Out Cross-Validation...');

% Chạy LOOCV
for ix = 1:numSamples
    % Tạo tập train và test
    testSample = data(ix, :);
    testLabel = labels(ix);
    
    % Tạo tập train bằng cách loại bỏ mẫu test
    trainData = data([1:ix-1, ix+1:numSamples], :);
    trainLabels = labels([1:ix-1, ix+1:numSamples]);

    % Tính khoảng cách từ mẫu test đến tất cả các mẫu train
    dist = zeros(1, length(trainLabels));
    for jx = 1:length(trainLabels)
        trainSample = trainData(jx, :);
        dist(jx) = sum(abs(testSample - trainSample)); % Khoảng cách Manhattan
    end
    
    % Tìm mẫu train gần nhất (nearest neighbor)
    [~, index] = min(dist);
    
    % Kiểm tra dự đoán có đúng không
    if strcmp(testLabel, trainLabels(index))
        correct = correct + 1; % Đúng
    else
        incorrect = incorrect + 1; % Sai
    end
end

% Tính và hiển thị độ chính xác
Accuracy = correct / numSamples;
fprintf("Số mẫu nhận diện sai = %d, Số mẫu nhận diện đúng = %d, Độ chính xác = %.2f%%\n", ...
    incorrect, correct, Accuracy * 100);
