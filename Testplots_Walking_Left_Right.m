%% Right leg
% Create figure

figure;
set(gcf, 'Position', [100 100 1200 800]); % Larger figure

% Define titles and data
titles = {
    'Ankle Angle (°)', 'Ankle Moment (Nm/kg)', 'Ankle Power (W/kg)';
    'Knee Angle (°)',  'Knee Moment (Nm/kg)',  'Knee Power (W/kg)';
    'Hip Angle (°)',   'Hip Moment (Nm/kg)',   'Hip Power (W/kg)'};

data = {
    ankleAngle_Right, M_ankle_Right_walk, P_ankle_Right_walk;
    kneeAngle_Right,  M_knee_Right_walk,  P_knee_Right_walk;
    hipAngle_Right,   M_hip_Right_walk,   P_hip_Right_walk};

% Loop through 3x3 grid
for row = 1:3
    for col = 1:3
        subplot(3,3,(row-1)*3 + col)
        
        % Plot the data in the defined range
        plot(gait_percent1, data{row,col}(idx_start_r:idx_end_r), "green", 'LineWidth', 1.5);
        hold on; grid on;
        
        % Add reference lines
        xline(toeoff_percent_r_walk, '--k', 'LineWidth', 1);  % Vertical line at toeoff
        yline(0, '--k', 'LineWidth', 1);   % Horizontal line at 0
        
        % Set labels and title
        if row == 3
            xlabel('Gait Cycle (%)');
        end
        
        % Assign y-axis labels with sign conventions based on row and column
        if col == 1  % Angle plots
            switch row
                case 1  % Ankle
                    ylabel({ 'Plantarflexion (-)/ Dorsiflexion (+) '});
                case 2  % Knee
                    ylabel({ ' Extension (-) / Flexion (+)'});
                case 3  % Hip
                    ylabel({ 'Extension (-) / Flexion (+) '});
            end
        elseif col == 2  % Moment plots
            switch row
                case 1  % Ankle
                    ylabel({ 'Plantarflexion (-)/ Dorsiflexion (+) '});
                case 2  % Knee
                    ylabel({ ' Extension (-) / Flexion (+)'});
                case 3  % Hip
                    ylabel({ 'Extension (-) / Flexion (+) '});
            end
        else  % col == 3, Power plots
            ylabel({'Absorption (-) / Generation (+) /'});
        end
        
        title(titles{row,col});
    end
end

% Adjust layout for better spacing
sgtitle('Right Leg Joint Angles, Moments, and Powers');

%% Left leg
% Create figure
figure;
set(gcf, 'Position', [100 100 1200 800]); % Larger figure

% Define titles and data
titles = {
    'Ankle Angle (°)', 'Ankle Moment (Nm/kg)', 'Ankle Power (W/kg)';
    'Knee Angle (°)',  'Knee Moment (Nm/kg)',  'Knee Power (W/kg)';
    'Hip Angle (°)',   'Hip Moment (Nm/kg)',   'Hip Power (W/kg)'};

data = {
    ankleAngle_Left, M_ankle_Left_walk, P_ankle_Left_walk;
    kneeAngle_Left,  M_knee_Left_walk,  P_knee_Left_walk;
    hipAngle_Left,   M_hip_Left_walk,   P_hip_Left_walk};

% Loop through 3x3 grid
for row = 1:3
    for col = 1:3
        subplot(3,3,(row-1)*3 + col)
        
        % Plot the data in the defined range
        plot(gait_percent2, data{row,col}(idx_start_l:idx_end_l), "r-",'LineWidth', 1.5);
        hold on; grid on;
        
        % Add reference lines
        xline(toeoff_percent_l_walk, '--k', 'LineWidth', 1);  % Vertical line at 60
        yline(0, '--k', 'LineWidth', 1);   % Horizontal line at 0
        
        % Set labels and title
        if row == 3
            xlabel('Gait Cycle (%)');
        end
        
        % Assign y-axis labels with sign conventions based on row and column
        if col == 1  % Angle plots
            switch row
                case 1  % Ankle
                    ylabel({ 'Plantarflexion (-)/ Dorsiflexion (+) '});
                case 2  % Knee
                    ylabel({ ' Extension (-) / Flexion (+)'});
                case 3  % Hip
                    ylabel({ 'Extension (-) / Flexion (+) '});
            end
        elseif col == 2  % Moment plots
            switch row
                case 1  % Ankle
                    ylabel({ 'Plantarflexion (-)/ Dorsiflexion (+) '});
                case 2  % Knee
                    ylabel({' Extension (-) / Flexion (+)'});
                case 3  % Hip
                    ylabel({ 'Extension (-) / Flexion (+) '});
            end
        else  % col == 3, Power plots
            ylabel({'Absorption (-) / Generation (+)'});
        end
        
        title(titles{row,col});
    end
end

% Adjust layout for better spacing
sgtitle('Left Leg Joint Angles, Moments, and Powers');