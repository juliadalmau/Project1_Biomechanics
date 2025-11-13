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
    ankleAngle_Left_jogging, M_ankle_Left_jogging, P_ankle_Left_jogging;
    kneeAngle_Left_jogging,  M_knee_Left_jogging,  P_knee_Left_jogging;
    hipAngle_Left_jogging,   M_hip_Left_jogging,   P_hip_Left_jogging};

% Loop through 3x3 grid
for row = 1:3
    for col = 1:3
        subplot(3,3,(row-1)*3 + col)
        
        % Plot the data in the defined range
        plot(gait_percent2_jogging, data{row,col}(idx_start_l_jogging:idx_end_l_jogging), "r-",'LineWidth', 1.5);
        hold on; grid on;
        
        % Add reference lines
        xline(toeoff_percent_l_jogging, '--k', 'LineWidth', 1);  % Vertical line at 60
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

sgtitle('Left Leg Joint Angles, Moments, and Powers for Jogging');