import Left03Data
namespace WagonLeft.R03
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b3_224 : rect (rowOK C 3 3) 224 8 512=true := by decide +kernel
theorem b3_232 : rect (rowOK C 3 3) 232 8 512=true := by decide +kernel
theorem b3_240 : rect (rowOK C 3 3) 240 3 512=true := by decide +kernel
theorem b4_0 : rect (rowOK C 3 4) 0 8 512=true := by decide +kernel
theorem b4_8 : rect (rowOK C 3 4) 8 8 512=true := by decide +kernel
theorem b4_16 : rect (rowOK C 3 4) 16 8 512=true := by decide +kernel
end WagonLeft.R03
