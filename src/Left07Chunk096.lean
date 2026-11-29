import Left07Data
namespace WagonLeft.R07
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_8 : rect (rowOK C 7 4) 8 8 512=true := by decide +kernel
theorem b4_16 : rect (rowOK C 7 4) 16 8 512=true := by decide +kernel
theorem b4_24 : rect (rowOK C 7 4) 24 8 512=true := by decide +kernel
theorem b4_32 : rect (rowOK C 7 4) 32 8 512=true := by decide +kernel
theorem b4_40 : rect (rowOK C 7 4) 40 8 512=true := by decide +kernel
theorem b4_48 : rect (rowOK C 7 4) 48 8 512=true := by decide +kernel
end WagonLeft.R07
