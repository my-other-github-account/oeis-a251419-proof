import Left09Data
namespace WagonLeft.R09
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_856 : rect (rowOK C 9 4) 856 8 512=true := by decide +kernel
theorem b4_864 : rect (rowOK C 9 4) 864 8 512=true := by decide +kernel
theorem b4_872 : rect (rowOK C 9 4) 872 3 512=true := by decide +kernel
theorem b5_0 : rect (rowOK C 9 5) 0 8 512=true := by decide +kernel
theorem b5_8 : rect (rowOK C 9 5) 8 8 512=true := by decide +kernel
theorem b5_16 : rect (rowOK C 9 5) 16 8 512=true := by decide +kernel
end WagonLeft.R09
