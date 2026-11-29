import Left17Data
namespace WagonLeft.R17
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_32 : rect (rowOK C 17 4) 32 8 512=true := by decide +kernel
theorem b4_40 : rect (rowOK C 17 4) 40 8 512=true := by decide +kernel
theorem b4_48 : rect (rowOK C 17 4) 48 8 512=true := by decide +kernel
theorem b4_56 : rect (rowOK C 17 4) 56 8 512=true := by decide +kernel
theorem b4_64 : rect (rowOK C 17 4) 64 8 512=true := by decide +kernel
theorem b4_72 : rect (rowOK C 17 4) 72 8 512=true := by decide +kernel
end WagonLeft.R17
