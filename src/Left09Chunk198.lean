import Left09Data
namespace WagonLeft.R09
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_712 : rect (rowOK C 9 4) 712 8 512=true := by decide +kernel
theorem b4_720 : rect (rowOK C 9 4) 720 8 512=true := by decide +kernel
theorem b4_728 : rect (rowOK C 9 4) 728 8 512=true := by decide +kernel
theorem b4_736 : rect (rowOK C 9 4) 736 8 512=true := by decide +kernel
theorem b4_744 : rect (rowOK C 9 4) 744 8 512=true := by decide +kernel
theorem b4_752 : rect (rowOK C 9 4) 752 8 512=true := by decide +kernel
end WagonLeft.R09
