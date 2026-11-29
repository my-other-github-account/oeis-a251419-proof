import Left02Data
namespace WagonLeft.R02
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b0_80 : rect (rowOK C 2 0) 80 5 512=true := by decide +kernel
theorem b1_0 : rect (rowOK C 2 1) 0 8 512=true := by decide +kernel
theorem b1_8 : rect (rowOK C 2 1) 8 8 512=true := by decide +kernel
theorem b1_16 : rect (rowOK C 2 1) 16 8 512=true := by decide +kernel
theorem b1_24 : rect (rowOK C 2 1) 24 8 512=true := by decide +kernel
theorem b1_32 : rect (rowOK C 2 1) 32 8 512=true := by decide +kernel
end WagonLeft.R02
