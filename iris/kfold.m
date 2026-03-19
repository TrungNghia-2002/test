% --- Phần 4: Phương pháp đánh giá K-fold (với K = 5) ---
clear all
close all

% Tải bộ dữ liệu Iris
load fisheriris;
data = meas; % Đặc trưng của hoa Iris (150 mẫu, 4 đặc trưng)
labels = species; % Nhãn của hoa Iris (setosa, versicolor, virginica)

% Xác định K cho K-fold cross-validation
K = 5;

% Tạo các chỉ số cho K-fold cross-validation
cv = cvpartition(labels, 'KFold', K);

disp('Bắt đầu quá trình K-fold cross-validation...');

for foldi = 1:K
    % Chia tập huấn luyện và kiểm thử cho từng lần gập
    train_idx = training(cv, foldi);
    test_idx = test(cv, foldi);
    
    dataTrain = data(train_idx, :);
    labelsTrain = labels(train_idx);
    
    dataTest = data(test_idx, :);
    labelsTest = labels(test_idx);
    
    % Khởi tạo bộ đếm cho số lượng đúng và sai
    correct = 0;
    incorrect = 0;
    
    % Hiển thị thông tin gập hiện tại
    fprintf('Lần gập #%d\n', foldi);
    fprintf('Số lượng mẫu train: %d\n', length(labelsTrain));
    fprintf('Số lượng mẫu test: %d\n', length(labelsTest));
    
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
            correct = correct + 1;
        else
            incorrect = incorrect + 1;
        end
    end
    
    % Tính và lưu lại độ chính xác cho từng gập
    Accuracy(foldi) = correct / (correct + incorrect);
    fprintf("Lần gập #%d: Số mẫu nhận diện sai = %d  và Độ chính xác = %.2f%%\n", foldi, incorrect, Accuracy(foldi) * 100);
end

% Tính và hiển thị độ chính xác trung bình
avg = mean(Accuracy);
fprintf("Độ chính xác trung bình của hệ thống là %.2f%%\n", avg * 100);
