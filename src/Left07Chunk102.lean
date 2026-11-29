import Left07Data
namespace WagonLeft.R07
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_56 : rect (rowOK C 7 4) 56 8 512=true := by decide +kernel
theorem b4_64 : rect (rowOK C 7 4) 64 8 512=true := by decide +kernel
theorem b4_72 : rect (rowOK C 7 4) 72 8 512=true := by decide +kernel
theorem b4_80 : rect (rowOK C 7 4) 80 8 512=true := by decide +kernel
theorem b4_88 : rect (rowOK C 7 4) 88 8 512=true := by decide +kernel
theorem b4_96 : rect (rowOK C 7 4) 96 8 512=true := by decide +kernel
end WagonLeft.R07
