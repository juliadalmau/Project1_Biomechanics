%% Left Leg: Walking vs Jogging Comparison
% Create figure
figure;
set(gcf, 'Position', [100 100 1400 900]); % Larger figure for better visibility

% Define titles
titles = {
    'Ankle Angle (°)', 'Ankle Moment (Nm/kg)', 'Ankle Power (W/kg)';
    'Knee Angle (°)',  'Knee Moment (Nm/kg)',  'Knee Power (W/kg)';
    'Hip Angle (°)',   'Hip Moment (Nm/kg)',   'Hip Power (W/kg)'};

% Define data for Walking
data_walk = {
    ankleAngle_Left_walk, M_ankle_Left_walk, P_ankle_Left_walk;
    kneeAngle_Left_walk,  M_knee_Left_walk,  P_knee_Left_walk;
    hipAngle_Left_walk,   M_hip_Left_walk,   P_hip_Left_walk};

% Define data for Jogging
data_jog = {
    ankleAngle_Left_jogging, M_ankle_Left_jogging, P_ankle_Left_jogging;
    kneeAngle_Left_jogging,  M_knee_Left_jogging,  P_knee_Left_jogging;
    hipAngle_Left_jogging,   M_hip_Left_jogging,   P_hip_Left_jogging};

% Loop through 3x3 grid
for row = 1:3
    for col = 1:3
        subplot(3,3,(row-1)*3 + col)
        
        % Plot Walking data
        p1 = plot(gait_percent_walk, data_walk{row,col}(idx_start_l_walk:idx_end_l_walk), ...
             'b-', 'LineWidth', 2, 'DisplayName', 'Walking');
        hold on;
        p2 = plot(gait_percent2_jogging, data_jog{row,col}(idx_start_l_jogging:idx_end_l_jogging), ...
             'r-', 'LineWidth', 2, 'DisplayName', 'Jogging');
        grid on; hold on;

        xline([toeoff_percent_l_walk,toeoff_percent_l_jogging_2],'--', 'LineWidth', 1.5, 'Color', [0.3 0.3 0.3]);  
        yline(0, '--', 'LineWidth', 1.5, 'Color', [0.3 0.3 0.3]);


      
        % Set labels
        if row == 3  % Only bottom row gets x-label
            xlabel('Gait Cycle (%)', 'FontSize', 12);
        end
        
        % Assign y-axis labels
        if col == 1  % Angle plots
            switch row
                case 1
                    ylabel({'Angle [degrees]'; 'Plantarflexion (-) / Dorsiflexion (+)'}, 'FontSize', 10);
                case 2
                    ylabel({'Angle [degrees]'; 'Extension (-) / Flexion (+)'}, 'FontSize', 10);
                case 3
                    ylabel({'Angle [degrees]'; 'Extension (-) / Flexion (+)'}, 'FontSize', 10);
            end
        elseif col == 2  % Moment plots
            switch row
                case 1
                    ylabel({'Moment [Nm/kg]'; 'Plantarflexion (-) / Dorsiflexion (+)'}, 'FontSize', 10);
                case 2
                    ylabel({'Moment [Nm/kg]'; 'Extension (-) / Flexion (+)'}, 'FontSize', 10);
                case 3
                    ylabel({'Moment [Nm/kg]'; 'Extension (-) / Flexion (+)'}, 'FontSize', 10);
            end
        else  % Power plots
            ylabel({'Power [W/kg]'; 'Absorption (-) / Generation (+)'}, 'FontSize', 10);
        end
        
        title(titles{row,col}, 'FontSize', 13, 'FontWeight', 'bold');
        
        hold off;
    end
end

% Add overall title
sgtitle('Left Leg: Walking vs Jogging Comparison', 'FontSize', 16, 'FontWeight', 'bold');
% Create a single legend outside the plot area
hL = legend([p1 p2], {'Walking','Jogging'}, 'FontSize', 12, 'Orientation', 'vertical');
newPosition = [0.92 0.45 0.05 0.05]; % Adjust position (x, y, width, height)
set(hL, 'Position', newPosition);
sgtitle('Left Leg: Walking vs Jogging Comparison', 'FontSize', 16, 'FontWeight', 'bold');

