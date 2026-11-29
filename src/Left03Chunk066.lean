import Left03Data
namespace WagonLeft.R03
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b2_80 : rect (rowOK C 3 2) 80 8 512=true := by decide +kernel
theorem b2_88 : rect (rowOK C 3 2) 88 8 512=true := by decide +kernel
theorem b3_0 : rect (rowOK C 3 3) 0 8 512=true := by decide +kernel
theorem b3_8 : rect (rowOK C 3 3) 8 8 512=true := by decide +kernel
theorem b3_16 : rect (rowOK C 3 3) 16 8 512=true := by decide +kernel
theorem b3_24 : rect (rowOK C 3 3) 24 8 512=true := by decide +kernel
end WagonLeft.R03
