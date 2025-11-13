readData_2025;
%---------------------gather frames-----------------------
frames = data_trc.Frame; 
%---------------------segment length-------------------------------------
%  a)create arrays to store segment lenght estimation
footX_Right = zeros(height(data_trc),1);
footY_Right = zeros(height(data_trc),1);
footX_Left = zeros(height(data_trc),1);
footY_Left = zeros(height(data_trc),1); 
foot_Right = zeros(height(data_trc),1);
foot_Left = zeros(height(data_trc),1);

ShinX_Right = zeros(height(data_trc),1);
ShinY_Right = zeros(height(data_trc),1);
ShinX_Left = zeros(height(data_trc),1);
ShinY_Left = zeros(height(data_trc),1);
Shin_Right = zeros(height(data_trc),1);
Shin_Left = zeros(height(data_trc),1);

ThighX_Right = zeros(height(data_trc),1);
ThighY_Right = zeros(height(data_trc),1);
ThighX_Left = zeros(height(data_trc),1);
ThighY_Left = zeros(height(data_trc),1);
Thigh_Right = zeros(height(data_trc),1);
Thigh_Left = zeros(height(data_trc),1);

%  b)calculate segment lenght accross the entire motion, to get an avarage.
%  The relative distance between the markers should be consistent
for i=1:row   
    footX_Right(i) = RANKLE_x(i) - RTOE_x(i);
    footY_Right(i) = RANKLE_y(i) - RTOE_y(i);
    footX_Left(i) = LANKLE_x(i) - LTOE_x(i);
    footY_Left(i) = LANKLE_y(i) - LTOE_y(i);
    foot_Right(i) = sqrt((footX_Right(i)^2)+(footY_Right(i)^2));
    foot_Left(i) = sqrt((footX_Left(i)^2)+(footY_Left(i)^2));

    ShinX_Right(i) = RKNEE_x(i) - RANKLE_x(i);
    ShinY_Right(i) = RKNEE_y(i) - RANKLE_y(i);
    ShinX_Left(i) = LKNEE_x(i) - LANKLE_x(i);
    ShinY_Left(i) = LKNEE_y(i) - LANKLE_y(i);
    Shin_Right(i) = sqrt((ShinX_Right(i)^2)+(ShinY_Right(i)^2));
    Shin_Left(i) = sqrt((ShinX_Left(i)^2)+(ShinY_Left(i)^2));

    ThighX_Right(i) = RHIP_x(i) - RKNEE_x(i);
    ThighY_Right(i) = RHIP_y(i) - RKNEE_y(i);
    ThighX_Left(i) = LHIP_x(i) - LKNEE_x(i);
    ThighY_Left(i) = LHIP_y(i) - LKNEE_y(i);
    Thigh_Right(i) = sqrt((ThighX_Right(i)^2)+(ThighY_Right(i)^2));
    Thigh_Left(i) = sqrt((ThighX_Left(i)^2)+(ThighY_Left(i)^2));
end

% c)Calculate average segment lengths for each side, 
% used data from all the frames and not a single frame
avgFoot_Right = mean(foot_Right);
avgShin_Right = mean(Shin_Right);
avgThigh_Right = mean(Thigh_Right);

avgFoot_Left = mean(foot_Left);
avgShin_Left = mean(Shin_Left);
avgThigh_Left = mean(Thigh_Left);

%---------------------center of mass-------------------------------------
%  a)location /anthropometry table. Based on proximal references
COMf_Right_Proximal = 0.5*avgFoot_Right;
COMf_Left_Proximal = 0.5 * avgFoot_Left;

COMs_Right_Proximal = 0.433*avgShin_Right;
COMs_Left_Proximal = 0.433 * avgShin_Left;

COMt_Right_Proximal = 0.433 * avgThigh_Right;
COMt_Left_Proximal = 0.433 * avgThigh_Left;

%  b) mass/anthropometry table - M = 70.7 kg
Mf_Right = 70.7*0.0145;
Mf_Left = 70.7*0145;
Ms_Right = 70.7*0.0465;
Ms_Left = 70.7*0.0465;
Mt_Right = 70.7*0.1;
Mt_Left = 70.7*0.1;

% c) inercia/ anthropometry table radios of gyration distal reference
rFoot = 0.475;
rShin = 0.302;
rThigh = 0.323;

% Calculate the moments of inertia for each segment
Ifoot_Right = Mf_Right * ((rFoot*avgFoot_Right)^2);
Ifoot_Left = Mf_Left * ((rFoot*avgFoot_Left)^2);

Ishin_Right = Ms_Right * ((rShin*avgShin_Right)^2);
Ishin_Left = Ms_Left * ((rShin*avgShin_Left)^2);

Ithigh_Right = Mt_Right * ((rThigh*avgThigh_Right)^2);
Ithigh_Left = Mt_Left * ((rThigh*avgThigh_Left)^2);

