inverse_dynamics;

%% JOINT POWER CALCULATIONS - ADAPTED FOR WALKING AND JOGGING
BodyMass = 70.7; % kg

%% CALCULATE POWERS (Power = Moment × Angular Velocity / Body Mass)
if index == 1  % WALKING - calculate both right and left
    P_ankle_Right_walk = (M_ankle_Right_walk .* omegaAnkle_Right_walk) / BodyMass;
    P_knee_Right_walk = (M_knee_Right_walk .* omegaKnee_Right_walk) / BodyMass;
    P_hip_Right_walk = (M_hip_Right_walk .* omegaHip_Right_walk) / BodyMass;

    P_ankle_Left_walk = (M_ankle_Left_walk .* omegaAnkle_Left_walk) / BodyMass;
    P_knee_Left_walk = (M_knee_Left_walk .* omegaKnee_Left_walk) / BodyMass;
    P_hip_Left_walk = (M_hip_Left_walk .* omegaHip_Left_walk) / BodyMass;

end
if index==2 %%Jogging
    P_ankle_Left_jogging = (M_ankle_Left_jogging .* omegaAnkle_Left_jogging) / BodyMass;
    P_knee_Left_walk = (M_knee_Left_jogging .* omegaKnee_Left_jogging) / BodyMass;
    P_hip_Left_walk = (M_hip_Left_jogging .* omegaHip_Left_jogging) / BodyMass;
end


