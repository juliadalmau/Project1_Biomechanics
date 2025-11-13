initial_conditions;

%---------------------kinematics-------------------------------------
% a)time
sampleRate = 100; %hz
dtime = 1/sampleRate; %s
% a)angular motion at COM.
% a.1) Determine the sagitall plane angles of the joints
dy_Foot_Right = zeros(height(data_trc),1);%y coordinates difference
dx_Foot_Right = zeros(height(data_trc),1);%x coordinates difference
dy_Foot_Left = zeros(height(data_trc),1);
dx_Foot_Left = zeros(height(data_trc),1);
thetaFoot_Right_Direction = zeros(height(data_trc),1);%direction for linear motion
thetaFoot_Left_Direction = zeros(height(data_trc),1);

dy_Shin_Right = zeros(height(data_trc),1);
dx_Shin_Right = zeros(height(data_trc),1);
dy_Shin_Left = zeros(height(data_trc),1);
dx_Shin_Left = zeros(height(data_trc),1);
thetaShin_Right_Direction = zeros(height(data_trc),1);
thetaShin_Left_Direction = zeros(height(data_trc),1);

dy_Thigh_Right = zeros(height(data_trc),1);
dx_Thigh_Right = zeros(height(data_trc),1);
dy_Thigh_Left = zeros(height(data_trc),1);
dx_Thigh_Left = zeros(height(data_trc),1);
thetaThigh_Right_Direction = zeros(height(data_trc),1);
thetaThigh_Left_Direction = zeros(height(data_trc),1);
thetaPelvic = zeros(height(data_trc),1);

hipAngle_Right = zeros(height(data_trc),1);
hipAngle_Left = zeros(height(data_trc),1);
kneeAngle_Right = zeros(height(data_trc),1);
kneeAngle_Left = zeros(height(data_trc),1);
ankleAngle_Right = zeros(height(data_trc),1);
ankleAngle_Left = zeros(height(data_trc),1);

%As atan2d works from from +180 to -180, when finding the direction between
%the segments (joint), without the wrapped the operation can lead to errors,
%as when the angle has done more than have a rotation switches direction.
%With this operation add 180 deg, as mod works for positive values, then
%finds the location 360 rotation, and recenters the result to -180,180
%range
function wrapped = wrapTo180(angle)
    wrapped = mod(angle + 180, 360) - 180;
end

for i=1:row 
    %segment angles. Segment direction in the xy coordinates
    dy_Foot_Right(i) = RTOE_y(i)-RANKLE_y(i);
    dx_Foot_Right(i) =RTOE_x(i)-RANKLE_x(i);
    dy_Foot_Left(i) = LTOE_y(i)-LANKLE_y(i);
    dx_Foot_Left(i) =LTOE_x(i)-LANKLE_x(i);    
    thetaFoot_Right_Direction(i) = atan2d(dy_Foot_Right(i),dx_Foot_Right(i));
    thetaFoot_Left_Direction(i) = atan2d(dy_Foot_Left(i),dx_Foot_Left(i));

    dy_Shin_Right(i) = RANKLE_y(i) - RKNEE_y(i);
    dx_Shin_Right(i) = RANKLE_x(i) - RKNEE_x(i);
    dy_Shin_Left(i) = LANKLE_y(i) - LKNEE_y(i);
    dx_Shin_Left(i) = LANKLE_x(i) - LKNEE_x(i);    
    thetaShin_Right_Direction(i) = atan2d(dy_Shin_Right(i),dx_Shin_Right(i));
    thetaShin_Left_Direction(i) = atan2d(dy_Shin_Left(i),dx_Shin_Left(i));    

    dy_Thigh_Right(i) = RKNEE_y(i) - RHIP_y(i);
    dx_Thigh_Right(i) = RKNEE_x(i) - RHIP_x(i);
    dy_Thigh_Left(i) = LKNEE_y(i) - LHIP_y(i);
    dx_Thigh_Left(i) = LKNEE_x(i) - LHIP_x(i);    
    thetaThigh_Right_Direction(i) = atan2d(dy_Thigh_Right(i),dx_Thigh_Right(i));
    thetaThigh_Left_Direction(i) = atan2d(dy_Thigh_Left(i),dx_Thigh_Left(i));     

    thetaPelvic(i) = atan2d((PELO_y(i)-PELP_y(i)),(PELO_x(i)-PELP_x(i)));

    %Joint Angles
    %Hip angle: thigh vs pelvis
    %Anatomical meaning: 0° = neutral, positive = flexion, negative = extension
    hipAngle_Right(i) = wrapTo180(thetaThigh_Right_Direction(i) - thetaPelvic(i));
    hipAngle_Left(i) = wrapTo180(thetaThigh_Left_Direction(i) - thetaPelvic(i));

    %Knee angle: shin vs thigh
    %Anatomical meaning: 0° = extension, positive = flexion, negative = hyperextension
    kneeAngle_Right(i) = wrapTo180(-thetaShin_Right_Direction(i) + thetaThigh_Right_Direction(i));
    kneeAngle_Left(i) = wrapTo180(-thetaShin_Left_Direction(i) + thetaThigh_Left_Direction(i));

    %Ankle angle: foot vs shin
    %Anatomical meaning: 90° = neutral, >90° = dorsiflexion, <90° = plantarflexion
    %Then angles subratact 90° to set 0° as neutral
    ankleAngle_Right(i) = wrapTo180(thetaFoot_Right_Direction(i) - thetaShin_Right_Direction(i)-90);
    ankleAngle_Left(i) = wrapTo180(thetaFoot_Left_Direction(i) - thetaShin_Left_Direction(i) -90);
end


%% DEFINE GAIT CYCLE FRAMES BASED ON INDEX

%Walking:
FootStrike_right = 562;
ToeOff_right = 618;
FootStrike_next_right = 659;

FootStrike_left = 511;
ToeOff_left = 571;
FootStrike_next_left = 609;

idx_start_r = find(frames == FootStrike_right);
idx_end_r   = find(frames == FootStrike_next_right);
cycle_frames_r = frames(idx_start_r:idx_end_r);

idx_start_l = find(frames == FootStrike_left);
idx_end_l   = find(frames == FootStrike_next_left);
cycle_frames_l = frames(idx_start_l:idx_end_l);

N1 = length(cycle_frames_r);
gait_percent1 = linspace(0,100,N1);

N2 = length(cycle_frames_l);
gait_percent2 = linspace(0,100,N2);

% Jogging frames - LEFT FOOT ONLY
FootStrike_left_jogging = 166;
ToeOff_left_jogging  = 193;
FootStrike_next_left_jogging  = 236;

idx_start_l_jogging  = find(frames == FootStrike_left_jogging);
idx_end_l_jogging    = find(frames == FootStrike_next_left_jogging);
cycle_frames_l_jogging  = frames(idx_start_l_jogging:idx_end_l_jogging);

N2_jogging  = length(cycle_frames_l_jogging);
gait_percent2_jogging  = linspace(0,100,N2_jogging);

%TOEoff walking
idx_toeoff_r = find(frames == ToeOff_right);
idx_toeoff_l   = find(frames == ToeOff_left);

rel_idx_toeoff_r = idx_toeoff_r - idx_start_r + 1;
toeoff_percent_r = gait_percent1(rel_idx_toeoff_r);

rel_idx_toeoff_l = idx_toeoff_l - idx_start_l + 1;
toeoff_percent_l = gait_percent2(rel_idx_toeoff_l);

%TOEoff jogging
idx_toeoff_l_jogging   = find(frames == ToeOff_left_jogging);
rel_idx_toeoff_l_jogging = idx_toeoff_l_jogging - idx_start_l_jogging + 1;
toeoff_percent_l_jogging = gait_percent2_jogging(rel_idx_toeoff_l_jogging);

% b)angular derivatives
%segment (COM) angular velocity and acceleration
omegaFoot_Right = zeros(height(data_trc),1);
omegaFoot_Left = zeros(height(data_trc),1);
alfaFoot_Right= zeros(height(data_trc),1);
alfaFoot_Left= zeros(height(data_trc),1);

omegaShin_Right = zeros(height(data_trc),1);
omegaShin_Left = zeros(height(data_trc),1);
alfaShin_Right = zeros(height(data_trc),1);
alfaShin_Left = zeros(height(data_trc),1);

omegaThigh_Right = zeros(height(data_trc),1);
omegaThigh_Left = zeros(height(data_trc),1);
alfaThigh_Right = zeros(height(data_trc),1);
alfaThigh_Left = zeros(height(data_trc),1);

%joint angular velocity and acceleration
omegaKnee_Right = zeros(height(data_trc),1);
omegaKnee_Left = zeros(height(data_trc),1);
alfaKnee_Right = zeros(height(data_trc),1);
alfaKnee_Left = zeros(height(data_trc),1);

omegaAnkle_Right = zeros(height(data_trc),1);
omegaAnkle_Left = zeros(height(data_trc),1);
alfaAnkle_Right = zeros(height(data_trc),1);
alfaAnkle_Left = zeros(height(data_trc),1);

omegaHip_Right = zeros(height(data_trc),1);
omegaHip_Left = zeros(height(data_trc),1);
alfaHip_Right = zeros(height(data_trc),1);
alfaHip_Left = zeros(height(data_trc),1);

%angles change to radians and unwrap for true rotation
% b.1) foot
for i = 2:row
    omegaAnkle_Right(i) = (unwrap(deg2rad(ankleAngle_Right(i))) - unwrap(deg2rad(ankleAngle_Right(i-1)))) / dtime;
    omegaAnkle_Left(i) = (unwrap(deg2rad(ankleAngle_Left(i))) - unwrap(deg2rad(ankleAngle_Left(i-1)))) / dtime;
    omegaFoot_Right(i) = (unwrap(deg2rad(thetaFoot_Right_Direction(i))) - unwrap(deg2rad(thetaFoot_Right_Direction(i-1)))) / dtime;%First Derivative
    omegaFoot_Left(i)  = (unwrap(deg2rad(thetaFoot_Left_Direction(i)))  - unwrap(deg2rad(thetaFoot_Left_Direction(i-1))))  / dtime;

    if i >= 3
        alfaAnkle_Right(i) = (unwrap(deg2rad(ankleAngle_Right(i))) - 2*unwrap(deg2rad(ankleAngle_Right(i-1))) + unwrap(deg2rad(ankleAngle_Right(i-2)))) / (dtime^2);
        alfaAnkle_Left(i)  = (unwrap(deg2rad(ankleAngle_Left(i)))  - 2*unwrap(deg2rad(ankleAngle_Left(i-1)))  + unwrap(deg2rad(ankleAngle_Left(i-2))))  / (dtime^2);
        alfaFoot_Right(i) = (unwrap(deg2rad(thetaFoot_Right_Direction(i))) - 2*unwrap(deg2rad(thetaFoot_Right_Direction(i-1))) + unwrap(deg2rad(thetaFoot_Right_Direction(i-2)))) / (dtime^2);
        alfaFoot_Left(i) = (unwrap(deg2rad(thetaFoot_Left_Direction(i)))  - 2*unwrap(deg2rad(thetaFoot_Left_Direction(i-1)))  + unwrap(deg2rad(thetaFoot_Left_Direction(i-2))))  / (dtime^2);
    end
end


% b.2) shin
for i = 2:row
    omegaKnee_Right(i) = (unwrap(deg2rad(kneeAngle_Right(i))) - unwrap(deg2rad(kneeAngle_Right(i-1)))) / dtime;
    omegaKnee_Left(i) = (unwrap(deg2rad(kneeAngle_Left(i))) - unwrap(deg2rad(kneeAngle_Left(i-1)))) / dtime;
    omegaShin_Right(i) = (unwrap(deg2rad(thetaShin_Right_Direction(i))) - unwrap(deg2rad(thetaShin_Right_Direction(i-1)))) / dtime;
    omegaShin_Left(i)  = (unwrap(deg2rad(thetaShin_Left_Direction(i)))  - unwrap(deg2rad(thetaShin_Left_Direction(i-1))))  / dtime;

    if i >= 3
        alfaKnee_Right(i) = (unwrap(deg2rad(kneeAngle_Right(i))) - 2*unwrap(deg2rad(kneeAngle_Right(i-1))) + unwrap(deg2rad(kneeAngle_Right(i-2)))) / (dtime^2);
        alfaKnee_Left(i)  = (unwrap(deg2rad(kneeAngle_Left(i)))  - 2*unwrap(deg2rad(kneeAngle_Left(i-1)))  + unwrap(deg2rad(kneeAngle_Left(i-2))))  / (dtime^2);
        alfaShin_Right(i) = (unwrap(deg2rad(thetaShin_Right_Direction(i))) - 2*unwrap(deg2rad(thetaShin_Right_Direction(i-1))) + unwrap(deg2rad(thetaShin_Right_Direction(i-2)))) / (dtime^2);
        alfaShin_Left(i)  = (unwrap(deg2rad(thetaShin_Left_Direction(i)))  - 2*unwrap(deg2rad(thetaShin_Left_Direction(i-1)))  + unwrap(deg2rad(thetaShin_Left_Direction(i-2))))  / (dtime^2);
    end
end

% b.3) thigh
for i = 2:row
    omegaHip_Right(i) = (unwrap(deg2rad(hipAngle_Right(i))) - unwrap(deg2rad(hipAngle_Right(i-1)))) / dtime;
    omegaHip_Left(i) = (unwrap(deg2rad(hipAngle_Left(i))) - unwrap(deg2rad(hipAngle_Left(i-1)))) / dtime;
    omegaThigh_Right(i) = (unwrap(deg2rad(thetaThigh_Right_Direction(i))) - unwrap(deg2rad(thetaThigh_Right_Direction(i-1)))) / dtime;
    omegaThigh_Left(i)  = (unwrap(deg2rad(thetaThigh_Left_Direction(i)))  - unwrap(deg2rad(thetaThigh_Left_Direction(i-1))))  / dtime;

    if i >= 3
        alfaHip_Right(i) = (unwrap(deg2rad(hipAngle_Right(i))) - 2*unwrap(deg2rad(hipAngle_Right(i-1))) + unwrap(deg2rad(hipAngle_Right(i-2)))) / (dtime^2);
        alfaHip_Left(i)  = (unwrap(deg2rad(hipAngle_Left(i)))  - 2*unwrap(deg2rad(hipAngle_Left(i-1)))  + unwrap(deg2rad(hipAngle_Left(i-2))))  / (dtime^2);
        alfaThigh_Right(i) = (unwrap(deg2rad(thetaThigh_Right_Direction(i))) - 2*unwrap(deg2rad(thetaThigh_Right_Direction(i-1))) + unwrap(deg2rad(thetaThigh_Right_Direction(i-2)))) / (dtime^2);
        alfaThigh_Left(i)  = (unwrap(deg2rad(thetaThigh_Left_Direction(i)))  - 2*unwrap(deg2rad(thetaThigh_Left_Direction(i-1)))  + unwrap(deg2rad(thetaThigh_Left_Direction(i-2))))  / (dtime^2);
    end
end

% c)linear motion at COM
footCOMX_Right = zeros(height(data_trc),1); footCOMX_Left = zeros(height(data_trc),1);
footCOMY_Right = zeros(height(data_trc),1); footCOMY_Left = zeros(height(data_trc),1);
speedFootX_Right = zeros(height(data_trc),1);  speedFootX_Left = zeros(height(data_trc),1);
speedFootY_Right = zeros(height(data_trc),1);  speedFootY_Left = zeros(height(data_trc),1);
accelerationFootX_Right = zeros(height(data_trc),1);  accelerationFootX_Left = zeros(height(data_trc),1);
accelerationFootY_Right = zeros(height(data_trc),1);  accelerationFootY_Left = zeros(height(data_trc),1);


shinCOMX_Right = zeros(height(data_trc),1); shinCOMX_Left = zeros(height(data_trc),1);
shinCOMY_Right = zeros(height(data_trc),1); shinCOMY_Left = zeros(height(data_trc),1);
speedShinX_Right = zeros(height(data_trc),1);  speedShinX_Left = zeros(height(data_trc),1);
accelerationShinX_Right = zeros(height(data_trc),1);  accelerationShinX_Left = zeros(height(data_trc),1);
speedShinY_Right = zeros(height(data_trc),1);  speedShinY_Left = zeros(height(data_trc),1);
accelerationShinY_Right = zeros(height(data_trc),1);  accelerationShinY_Left = zeros(height(data_trc),1);

thighCOMX_Right = zeros(height(data_trc),1); thighCOMX_Left = zeros(height(data_trc),1);
thighCOMY_Right = zeros(height(data_trc),1); thighCOMY_Left = zeros(height(data_trc),1);
speedThighX_Right = zeros(height(data_trc),1);  speedThighX_Left = zeros(height(data_trc),1);
accelerationThighX_Right = zeros(height(data_trc),1);  accelerationThighX_Left = zeros(height(data_trc),1);
speedThighY_Right = zeros(height(data_trc),1);  speedThighY_Left = zeros(height(data_trc),1);
accelerationThighY_Right = zeros(height(data_trc),1);  accelerationThighY_Left = zeros(height(data_trc),1);

% c.1) foot
for i=1:row 
    %position COM in the coordinate system = (ANKLE + COM of the segment at the X/Y proyection)
    footCOMX_Right(i) = RANKLE_x(i) + COMf_Right_Proximal*cosd(thetaFoot_Right_Direction(i));
    footCOMY_Right(i) = RANKLE_y(i) + COMf_Right_Proximal*sind(thetaFoot_Right_Direction(i));
    footCOMX_Left(i) = LANKLE_x(i) + COMf_Left_Proximal*cosd(thetaFoot_Left_Direction(i));
    footCOMY_Left(i) = LANKLE_y(i) + COMf_Left_Proximal*sind(thetaFoot_Left_Direction(i));
    if (i>=2)%speed First Derivative
        speedFootX_Right(i) = (footCOMX_Right(i)-footCOMX_Right(i-1))/dtime;
        speedFootY_Right(i) = (footCOMY_Right(i)-footCOMY_Right(i-1))/dtime;
        speedFootX_Left(i) = (footCOMX_Left(i)-footCOMX_Left(i-1))/dtime;
        speedFootY_Left(i) = (footCOMY_Left(i)-footCOMY_Left(i-1))/dtime;
        if (i>=3)%acceleration Second Derivative
            accelerationFootX_Right(i) = (footCOMX_Right(i)-2*footCOMX_Right(i-1)+footCOMX_Right(i-2))/(dtime^2);
            accelerationFootY_Right(i) = (footCOMY_Right(i)-2*footCOMY_Right(i-1)+footCOMY_Right(i-2))/(dtime^2);
            accelerationFootX_Left(i) = (footCOMX_Left(i)-2*footCOMX_Left(i-1)+footCOMX_Left(i-2))/(dtime^2);
            accelerationFootY_Left(i) = (footCOMY_Left(i)-2*footCOMY_Left(i-1)+footCOMY_Left(i-2))/(dtime^2);  
        end
    end
end


% c.2) shin
for i=1:row 
    shinCOMX_Right(i) = RKNEE_x(i) + COMs_Right_Proximal*cosd(thetaShin_Right_Direction(i));
    shinCOMY_Right(i) = RKNEE_y(i) + COMs_Right_Proximal*sind(thetaShin_Right_Direction(i));
    shinCOMX_Left(i) = LKNEE_x(i) + COMs_Left_Proximal*cosd(thetaShin_Left_Direction(i));
    shinCOMY_Left(i) = LKNEE_y(i) + COMs_Left_Proximal*sind(thetaShin_Left_Direction(i));
    if (i>=2)%speed
        speedShinX_Right(i) = (shinCOMX_Right(i)-shinCOMX_Right(i-1))/dtime;
        speedShinY_Right(i) = (shinCOMY_Right(i)-shinCOMY_Right(i-1))/dtime;
        speedShinX_Left(i) = (shinCOMX_Left(i)-shinCOMX_Left(i-1))/dtime;
        speedShinY_Left(i) = (shinCOMY_Left(i)-shinCOMY_Left(i-1))/dtime;
        if (i>=3)%acceleration
            accelerationShinX_Right(i) = (shinCOMX_Right(i)-2*shinCOMX_Right(i-1)+shinCOMX_Right(i-2))/(dtime^2);
            accelerationShinY_Right(i) = (shinCOMY_Right(i)-2*shinCOMY_Right(i-1)+shinCOMY_Right(i-2))/(dtime^2);
            accelerationShinX_Left(i) = (shinCOMX_Left(i)-2*shinCOMX_Left(i-1)+shinCOMX_Left(i-2))/(dtime^2);
            accelerationShinY_Left(i) = (shinCOMY_Left(i)-2*shinCOMY_Left(i-1)+shinCOMY_Left(i-2))/(dtime^2);
        end
    end
end

% c.3) thigh
for i=1:row 
    thighCOMX_Right(i) = RHIP_x(i) + COMt_Right_Proximal*cosd(thetaThigh_Right_Direction(i));
    thighCOMY_Right(i) = RHIP_y(i) + COMt_Right_Proximal*sind(thetaThigh_Right_Direction(i));
    thighCOMX_Left(i) = LHIP_x(i) + COMt_Left_Proximal*cosd(thetaThigh_Left_Direction(i));
    thighCOMY_Left(i) = LHIP_y(i) + COMt_Left_Proximal*sind(thetaThigh_Left_Direction(i));
    if (i>=2)%speed
        speedThighX_Right(i) = (thighCOMX_Right(i)-thighCOMX_Right(i-1))/dtime;
        speedThighY_Right(i) = (thighCOMY_Right(i)-thighCOMY_Right(i-1))/dtime;
        speedThighX_Left(i) = (thighCOMX_Left(i)-thighCOMX_Left(i-1))/dtime;
        speedThighY_Left(i) = (thighCOMY_Left(i)-thighCOMY_Left(i-1))/dtime;
        if (i>=3)%acceleration
            accelerationThighX_Right(i) = (thighCOMX_Right(i)-2*thighCOMX_Right(i-1)+thighCOMX_Right(i-2))/(dtime^2);
            accelerationThighY_Right(i) = (thighCOMY_Right(i)-2*thighCOMY_Right(i-1)+thighCOMY_Right(i-2))/(dtime^2);
            accelerationThighX_Left(i) = (thighCOMX_Left(i)-2*thighCOMX_Left(i-1)+thighCOMX_Left(i-2))/(dtime^2);
            accelerationThighY_Left(i) = (thighCOMY_Left(i)-2*thighCOMY_Left(i-1)+thighCOMY_Left(i-2))/(dtime^2);
        end
    end
end


% SAVE WALKING DATA FOR LATER COMPARISON with jogging
if index == 1 
    % Gait cycle
    idx_start_l_walk = idx_start_l;
    idx_end_l_walk = idx_end_l;
    gait_percent_walk = gait_percent2;
    
    % Joint angles
    ankleAngle_Right_walk=ankleAngle_Right;
    hipAngle_Right_walk = hipAngle_Right;
    kneeAngle_Right_walk = kneeAngle_Right;

    hipAngle_Left_walk = hipAngle_Left;
    kneeAngle_Left_walk = kneeAngle_Left;
    ankleAngle_Left_walk = ankleAngle_Left;
    
    % Joint angular velocities
    omegaHip_Right_walk = omegaHip_Right;
    omegaKnee_Right_walk = omegaKnee_Right;
    omegaAnkle_Right_walk = omegaAnkle_Right;
    omegaHip_Left_walk = omegaHip_Left;
    omegaKnee_Left_walk = omegaKnee_Left;
    omegaAnkle_Left_walk = omegaAnkle_Left;
    
    % Joint angular accelerations
    alfaHip_Right_walk = alfaHip_Right;
    alfaKnee_Right_walk = alfaKnee_Right;
    alfaAnkle_Right_walk = alfaAnkle_Right;

    alfaHip_Left_walk = alfaHip_Left;
    alfaKnee_Left_walk = alfaKnee_Left;
    alfaAnkle_Left_walk = alfaAnkle_Left;
    
    % Segment angular accelerations
    alfaFoot_Left_walk = alfaFoot_Left;
    alfaShin_Left_walk = alfaShin_Left;
    alfaThigh_Left_walk = alfaThigh_Left;
    
    % COM accelerations
    accelerationFootX_Left_walk = accelerationFootX_Left;
    accelerationFootY_Left_walk = accelerationFootY_Left;
    accelerationShinX_Left_walk = accelerationShinX_Left;
    accelerationShinY_Left_walk = accelerationShinY_Left;
    accelerationThighX_Left_walk = accelerationThighX_Left;
    accelerationThighY_Left_walk = accelerationThighY_Left;
    
    % COM positions
    footCOMX_Left_walk = footCOMX_Left;
    footCOMY_Left_walk = footCOMY_Left;
    shinCOMX_Left_walk = shinCOMX_Left;
    shinCOMY_Left_walk = shinCOMY_Left;
    thighCOMX_Left_walk = thighCOMX_Left;
    thighCOMY_Left_walk = thighCOMY_Left;

    toeoff_percent_l_walk =  toeoff_percent_l;
    toeoff_percent_r_walk = toeoff_percent_r;
    
end
    
if index == 2  
    % Joint angles
    hipAngle_Left_jogging = hipAngle_Left;
    kneeAngle_Left_jogging = kneeAngle_Left;
    ankleAngle_Left_jogging = ankleAngle_Left;
    
    % Joint angular velocities
    omegaHip_Left_jogging = omegaHip_Left;
    omegaKnee_Left_jogging = omegaKnee_Left;
    omegaAnkle_Left_jogging = omegaAnkle_Left;
    
    % Joint angular accelerations
    alfaHip_Left_jogging = alfaHip_Left;
    alfaKnee_Left_jogging = alfaKnee_Left;
    alfaAnkle_Left_jogging = alfaAnkle_Left;
    
    % Segment angular accelerations
    alfaFoot_Left_jogging = alfaFoot_Left;
    alfaShin_Left_jogging = alfaShin_Left;
    alfaThigh_Left_jogging = alfaThigh_Left;
    
    % COM accelerations
    accelerationFootX_Left_jogging = accelerationFootX_Left;
    accelerationFootY_Left_jogging = accelerationFootY_Left;
    accelerationShinX_Left_jogging = accelerationShinX_Left;
    accelerationShinY_Left_jogging = accelerationShinY_Left;
    accelerationThighX_Left_jogging = accelerationThighX_Left;
    accelerationThighY_Left_jogging = accelerationThighY_Left;
    
    % COM positions
    footCOMX_Left_jogging = footCOMX_Left;
    footCOMY_Left_jogging = footCOMY_Left;
    shinCOMX_Left_jogging = shinCOMX_Left;
    shinCOMY_Left_jogging = shinCOMY_Left;
    thighCOMX_Left_jogging = thighCOMX_Left;
    thighCOMY_Left_jogging = thighCOMY_Left;

    toeoff_percent_l_jogging_2 =  toeoff_percent_l_jogging;
    
end