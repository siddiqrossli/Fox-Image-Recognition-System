function FoxRecognitionApp
    % Main figure
    fig = figure('Position', [500, 300, 600, 400], ...
                 'Name', 'Fox Recognition App');
                 
    % UI Components
    % Button to load an image
    uicontrol('Style', 'pushbutton', ...
              'String', 'Load Image', ...
              'Position', [50, 300, 120, 40], ...
              'FontSize', 12, ...
              'Callback', @loadImage);

    % Button to classify the loaded image
    uicontrol('Style', 'pushbutton', ...
              'String', 'Classify', ...
              'Position', [50, 240, 120, 40], ...
              'FontSize', 12, ...
              'Callback', @classifyImage);

    % Axes to display the selected image
    imgAxes = axes('Parent', fig, ...
                   'Position', [0.4, 0.3, 0.5, 0.6]);

    % Text area to display the result
    resultText = uicontrol('Style', 'text', ...
                           'String', '', ...
                           'Position', [41.2, 79.2, 500, 30], ...
                           'FontSize', 12, ...
                           'HorizontalAlignment', 'left');

    % Initialize variables
    selectedImage = [];
    trainedNet = [];
    
    % Load the trained model at startup
    try
        load('FoxClassifier.mat', 'trainedNet');
    catch
        errordlg('The trained model file "FoxClassifier.mat" was not found. Please ensure it is in the current folder.', 'Model Error');
        return;
    end

    % Callback for the "Load Image" button
    function loadImage(~,~)
        [fileName, filePath] = uigetfile({'*.jpg;*.png;*.jpeg', 'Image Files (*.jpg, *.png, *.jpeg)'});
        if isequal(fileName, 0)
            return; % User canceled file selection
        end
        
        % Read and display the image
        selectedImage = imread(fullfile(filePath, fileName));
        axes(imgAxes); % Set focus to the axes
        imshow(selectedImage);
        title('Selected Image', 'FontSize', 14);
        
        % Clear previous result
        set(resultText, 'String', '');
    end

    % Callback for the "Classify" button
    function classifyImage(~,~)
        if isempty(selectedImage)
            errordlg('Please load an image before classifying.', 'Classification Error');
            return;
        end
        
        % Preprocess the image (resize to 224x224, as required by the network)
        resizedImage = imresize(selectedImage, [227, 227]);

        % Perform classification
        try
            label = classify(trainedNet, resizedImage);
            set(resultText, 'String', ['Predicted Fox: ', char(label)]);
        catch ME
            errordlg(['Error during classification: ', ME.message], 'Classification Error');
        end
    end
end