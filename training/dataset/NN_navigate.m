% -------------------------------------------------
%  (c) 2000-2004 Theodor Storm <theodor@tstorm.se>
%  http://www.tstorm.se
%  Modified by David Lee 2nd February 2007
% -------------------------------------------------
function NN_navigate(port,baud,time)
% avoid(port,baud,time)
% port = serial port to communicate with (port<0 ==> simulated robot, port>=0 ==> real robot
% baud = baud rate
% time = time to run behaviour

if nargin<3 time=120; end;
if nargin<2 baud=9600; end;
if nargin<1 port=-1; end;

ref=kiks_kopen([port,baud,1]);
kSetEncoders(ref,0,0);
reflex = 0;
t0=clock;
loops=0;

% Read the neural network from hard disk
load nnet5
net = nnet5.Network

while (kiks_ktime(port)<time)
   loops=loops+1;
   
   % Read the Khepara's range sensors and group them as necessary
   %(make sure you use the same input as by the FIS examples)
   reflex = kProximity(ref);
   left = sum(reflex(1:2))/200;
   front = sum(reflex(3:4))/200;
   right = sum(reflex(5:6))/200;
   
   
   % Use the Neural Network to compute the speed & turn rate.
   % DO NOT Forget to rescale the outputs of the network into
   % the correct range.
   op = net([left front right]');
   speed = op(1);
   turn = op(2);   
   
   % use the function to calculate the wheel speeds
   setWheelSpeeds(ref,speed,turn);
  
end;
%kGetEncoders(ref)
t=etime(clock,t0);
disp(sprintf('%.1f loops in %.1f seconds = %.1f loops/second (%.0f%%)\n',loops,t,loops/t,(time/t)*100));

kSetSpeed(ref,0,0);
kiks_kclose(ref);

% *************************************************************
% The following function implements the kinemtatics of the
% robot, converting turn speed and forward speed into speeds
% for the left and right wheels.

% DO NOT MAKE ANY CHANGES TO THIS FUNCTION 

function setWheelSpeeds(ref,velocity,rotation) 
   wheelRadius = 6; % mm
   turnRadius  = 24; % mm

   % Prevent the robot "drifiting to the left"
   % Seems to be a bug in KiKs?
   if abs(rotation)<0.01
       rotation = 0;
   end
   
   wl = (1/wheelRadius)*(velocity - turnRadius*rotation);
   wr = (1/wheelRadius)*(velocity + turnRadius*rotation);
   
   unitsPerRadPerSec = 0.75;
   kSetSpeed(ref,wl*unitsPerRadPerSec,wr*unitsPerRadPerSec);
  

