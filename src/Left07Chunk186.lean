import Left07Data
namespace WagonLeft.R07
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_728 : rect (rowOK C 7 4) 728 8 512=true := by decide +kernel
theorem b4_736 : rect (rowOK C 7 4) 736 8 512=true := by decide +kernel
theorem b4_744 : rect (rowOK C 7 4) 744 8 512=true := by decide +kernel
theorem b4_752 : rect (rowOK C 7 4) 752 8 512=true := by decide +kernel
theorem b4_760 : rect (rowOK C 7 4) 760 4 512=true := by decide +kernel
theorem b5_0 : rect (rowOK C 7 5) 0 8 512=true := by decide +kernel
end WagonLeft.R07
