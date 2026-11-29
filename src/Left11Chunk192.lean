import Left11Data
namespace WagonLeft.R11
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b5_216 : rect (rowOK C 11 5) 216 8 512=true := by decide +kernel
theorem b5_224 : rect (rowOK C 11 5) 224 8 512=true := by decide +kernel
theorem b5_232 : rect (rowOK C 11 5) 232 3 512=true := by decide +kernel
end WagonLeft.R11
