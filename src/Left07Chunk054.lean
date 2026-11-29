import Left07Data
namespace WagonLeft.R07
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b2_40 : rect (rowOK C 7 2) 40 8 512=true := by decide +kernel
theorem b2_48 : rect (rowOK C 7 2) 48 8 512=true := by decide +kernel
theorem b2_56 : rect (rowOK C 7 2) 56 8 512=true := by decide +kernel
theorem b2_64 : rect (rowOK C 7 2) 64 8 512=true := by decide +kernel
theorem b2_72 : rect (rowOK C 7 2) 72 8 512=true := by decide +kernel
theorem b2_80 : rect (rowOK C 7 2) 80 8 512=true := by decide +kernel
end WagonLeft.R07
