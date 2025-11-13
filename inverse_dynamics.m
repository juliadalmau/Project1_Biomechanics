kinematics;
g = 9.81;
BodyMass = 70.7;

%% RIGHT FOOT - FREE BODY DIAGRAM (WALKING ONLY)
if index == 1  % WALKING - analyze right foot
    FG_foot_y = Mf_Right * g; %gravity
    Fankle_x = zeros(height(data_trc),1);
    Fankle_y = zeros(height(data_trc),1);
    dFankle_foot_x = zeros(height(data_trc),1);
    dFankle_foot_y = zeros(height(data_trc),1);
    dFgr_x= zeros(height(data_trc),1);
    dFgr_y= zeros(height(data_trc),1);
    M_FGR= zeros(height(data_trc),1);
    M_Fankle_x= zeros(height(data_trc),1);
    M_Fankle_y= zeros(height(data_trc),1);
    M_ankle_Right= zeros(height(data_trc),1);
    
    
    for i=1:row 
        Fankle_x(i) = Mf_Right * accelerationFootX_Right(i) - FP2_force_x(i); % I: Force in ankle (x direction)
        Fankle_y(i) = Mf_Right * accelerationFootY_Right(i) - FP2_force_y(i) + FG_foot_y; % II: Force in ankle (y direction)
        
        dFankle_foot_x(i) = RANKLE_x(i) - footCOMX_Right(i); % distance between COM and origin Fankle
        dFankle_foot_y(i) = RANKLE_y(i) - footCOMY_Right(i);
        
        dFgr_x(i) = FP2_COP_x(i) - footCOMX_Right(i); % distance between COM and origin FGR
        dFgr_y(i) = FP2_COP_y(i) - footCOMY_Right(i);
        
        M_FGR(i) = (FP2_force_x(i) * dFgr_y(i)) - (FP2_force_y(i) * dFgr_x(i)); % Moment created by FGR
        M_Fankle_x(i) = dFankle_foot_y(i)* Fankle_x(i); % Moment created by Fankle_x
        M_Fankle_y(i) = dFankle_foot_x(i)* Fankle_y(i); % Moment created by Fankle_y
        
        M_ankle_Right(i) = (-M_FGR(i) + M_Fankle_x(i) + M_Fankle_y(i) + alfaFoot_Right(i) * Ifoot_Right)/(70.7); % III: Moment in ankle
    end
end


%% LEFT FOOT - FREE BODY DIAGRAM (WALKING AND JOGGING)
FG_foot_left_y = Mf_Left * g; %gravity
Fankle_left_x = zeros(height(data_trc),1);
Fankle_left_y = zeros(height(data_trc),1);
dFankle_foot_left_x = zeros(height(data_trc),1);
dFankle_foot_left_y = zeros(height(data_trc),1);
dFgr_left_x = zeros(height(data_trc),1);
dFgr_left_y = zeros(height(data_trc),1);
M_FGR_left = zeros(height(data_trc),1);
M_Fankle_left_x = zeros(height(data_trc),1);
M_Fankle_left_y = zeros(height(data_trc),1);
M_ankle_Left = zeros(height(data_trc),1);

% Determine which force plate to use based on index
if index == 1  % WALKING - left foot on FP1 (FP3)
    FP_force_x_left = FP1_force_x;  
    FP_force_y_left = FP1_force_y;
    FP_COP_x_left = FP1_COP_x;
    FP_COP_y_left = FP1_COP_y;
elseif index == 2  % JOGGING - left foot on FP2
    FP_force_x_left = FP2_force_x;
    FP_force_y_left = FP2_force_y;
    FP_COP_x_left = FP2_COP_x;
    FP_COP_y_left = FP2_COP_y;
end

for i=1:row 
    Fankle_left_x(i) = Mf_Left * accelerationFootX_Left(i) - FP_force_x_left(i); % I: Force in ankle (x direction)
    Fankle_left_y(i) = Mf_Left * accelerationFootY_Left(i) - FP_force_y_left(i) + FG_foot_left_y; % II: Force in ankle (y direction)
    dFankle_foot_left_x(i) = LANKLE_x(i) - footCOMX_Left(i); % distance between COM and origin Fankle
    dFankle_foot_left_y(i) = LANKLE_y(i) - footCOMY_Left(i);
    
    dFgr_left_x(i) = FP_COP_x_left(i) - footCOMX_Left(i); % distance between COM and origin FGR
    dFgr_left_y(i) = FP_COP_y_left(i) - footCOMY_Left(i);
    
    M_FGR_left(i) = (FP_force_x_left(i) * dFgr_left_y(i)) - (FP_force_y_left(i) * dFgr_left_x(i)); % Moment created by FGR
    M_Fankle_left_x(i) = dFankle_foot_left_y(i) * Fankle_left_x(i); % Moment created by Fankle_x
    M_Fankle_left_y(i) = dFankle_foot_left_x(i) * Fankle_left_y(i); % Moment created by Fankle_y
    
    M_ankle_Left(i) = (-M_FGR_left(i) + M_Fankle_left_x(i) + M_Fankle_left_y(i) + alfaFoot_Left(i) * Ifoot_Left)/(70.7); % III: Moment in ankle
end


%% RIGHT SHIN - FREE BODY DIAGRAM (WALKING ONLY)
if index == 1  % WALKING
    % Gravity
    FG_shin_y = -Ms_Right * g;
    
    F_knee_x = Ms_Right .* accelerationShinX_Right + Fankle_x;
    F_knee_y = Ms_Right .* accelerationShinY_Right + Fankle_y + FG_shin_y;
    
    % Lever arms (relative to COM)
    dFknee_shin_x  = RKNEE_x - shinCOMX_Right;
    dFknee_shin_y  = RKNEE_y - shinCOMY_Right;
    dFankle_shin_x = RANKLE_x - shinCOMX_Right;
    dFankle_shin_y = RANKLE_y - shinCOMY_Right;
    
    % Moments about COM due to joint forces
    M_Fknee  = dFknee_shin_x .* F_knee_y  - dFknee_shin_y .* F_knee_x;
    M_Fankle = dFankle_shin_x .* Fankle_y - dFankle_shin_y .* Fankle_x;
    
    % Net moment balance (counterclockwise positive)
    M_knee_Right = M_ankle_Right + M_Fankle - M_Fknee + alfaShin_Right .* Ishin_Right./70.7;
end

%% LEFT SHIN - FREE BODY DIAGRAM (WALKING AND JOGGING)

% Gravity
FG_shin_left_y = -Ms_Left * g;

% Net forces
F_knee_left_x = Ms_Left .* accelerationShinX_Left + Fankle_left_x;
F_knee_left_y = Ms_Left .* accelerationShinY_Left + Fankle_left_y + FG_shin_left_y;

% Lever arms (relative to COM)
dFknee_shin_left_x  = LKNEE_x - shinCOMX_Left;
dFknee_shin_left_y  = LKNEE_y - shinCOMY_Left;
dFankle_shin_left_x = LANKLE_x - shinCOMX_Left;
dFankle_shin_left_y = LANKLE_y - shinCOMY_Left;

% Moments about COM due to joint forces
M_Fknee_left  = dFknee_shin_left_x .* F_knee_left_y  - dFknee_shin_left_y .* F_knee_left_x;
M_Fankle_left = dFankle_shin_left_x .* Fankle_left_y - dFankle_shin_left_y .* Fankle_left_x;

% Net moment balance (counterclockwise positive)
M_knee_Left = M_ankle_Left + M_Fankle_left - M_Fknee_left + alfaShin_Left .* Ishin_Left./70.7;


%% RIGHT THIGH - FREE BODY DIAGRAM (WALKING ONLY)
if index == 1  % WALKING
    % Gravity (negative if y positive is upward)
    FG_thigh_y = -Mt_Right * g;
    
    % Net forces at the hip
    F_hip_x = Mt_Right .* accelerationThighX_Right + F_knee_x;  % Force in x
    F_hip_y = Mt_Right .* accelerationThighY_Right + F_knee_y + FG_thigh_y;  % Force in y
    
    % Lever arms (relative to thigh COM)
    dFhip_thigh_x  = RHIP_x  - thighCOMX_Right;
    dFhip_thigh_y  = RHIP_y  - thighCOMY_Right;
    dFknee_thigh_x = RKNEE_x - thighCOMX_Right;
    dFknee_thigh_y = RKNEE_y - thighCOMY_Right;
    
    % Moments about COM due to forces (using r × F)
    M_Fhip  = dFhip_thigh_x  .* F_hip_y  - dFhip_thigh_y  .* F_hip_x;
    M_Fknee = dFknee_thigh_x .* F_knee_y - dFknee_thigh_y .* F_knee_x;
    
    % Net hip moment (counterclockwise positive)
    M_hip_Right = -(M_knee_Right + M_Fknee - M_Fhip + alfaThigh_Right .* Ithigh_Right) ./ 70.7;  % Normalize to body weight
end

%% LEFT THIGH - FREE BODY DIAGRAM (WALKING AND JOGGING)

% Gravity (negative if y positive is upward)
FG_thigh_left_y = -Mt_Left * g;

% Net forces at the hip
F_hip_left_x = Mt_Left .* accelerationThighX_Left + F_knee_left_x;  % Force in x
F_hip_left_y = Mt_Left .* accelerationThighY_Left + F_knee_left_y + FG_thigh_left_y;  % Force in y

% Lever arms (relative to thigh COM)
dFhip_thigh_left_x  = LHIP_x  - thighCOMX_Left;
dFhip_thigh_left_y  = LHIP_y  - thighCOMY_Left;
dFknee_thigh_left_x = LKNEE_x - thighCOMX_Left;
dFknee_thigh_left_y = LKNEE_y - thighCOMY_Left;

% Moments about COM due to forces (using r × F)
M_Fhip_left  = dFhip_thigh_left_x  .* F_hip_left_y  - dFhip_thigh_left_y  .* F_hip_left_x;
M_Fknee_left = dFknee_thigh_left_x .* F_knee_left_y - dFknee_thigh_left_y .* F_knee_left_x;

% Net hip moment (counterclockwise positive)
M_hip_Left = -(M_knee_Left + M_Fknee_left - M_Fhip_left + alfaThigh_Left .* Ithigh_Left) ./ 70.7;  % Normalize to body weight


%% Saving walking data
if index == 1
    M_ankle_Right_walk = M_ankle_Right;
    M_knee_Right_walk = M_knee_Right;
    M_hip_Right_walk = M_hip_Right;

    M_ankle_Left_walk = M_ankle_Left;
    M_knee_Left_walk = M_knee_Left;
    M_hip_Left_walk = M_hip_Left;

    %Computing power
    P_ankle_Right_walk = (M_ankle_Right_walk .* omegaAnkle_Right_walk) / BodyMass;
    P_knee_Right_walk = (M_knee_Right_walk .* omegaKnee_Right_walk) / BodyMass;
    P_hip_Right_walk = (M_hip_Right_walk .* omegaHip_Right_walk) / BodyMass;

    P_ankle_Left_walk = (M_ankle_Left_walk .* omegaAnkle_Left_walk) / BodyMass;
    P_knee_Left_walk = (M_knee_Left_walk .* omegaKnee_Left_walk) / BodyMass;
    P_hip_Left_walk = (M_hip_Left_walk .* omegaHip_Left_walk) / BodyMass;


end
   
if index == 2   %SAVE JOGGING DATA
    M_ankle_Left_jogging = M_ankle_Left;
    M_knee_Left_jogging = M_knee_Left;
    M_hip_Left_jogging = M_hip_Left;

    %Computing power
    P_ankle_Left_jogging = (M_ankle_Left_jogging .* omegaAnkle_Left_jogging) / BodyMass;
    P_knee_Left_jogging = (M_knee_Left_jogging .* omegaKnee_Left_jogging) / BodyMass;
    P_hip_Left_jogging = (M_hip_Left_jogging .* omegaHip_Left_jogging) / BodyMass;
end





    
    