import Left06Data
namespace WagonLeft.R06
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_48 : rect (rowOK C 6 4) 48 8 512=true := by decide +kernel
theorem b4_56 : rect (rowOK C 6 4) 56 8 512=true := by decide +kernel
theorem b4_64 : rect (rowOK C 6 4) 64 8 512=true := by decide +kernel
theorem b4_72 : rect (rowOK C 6 4) 72 8 512=true := by decide +kernel
theorem b4_80 : rect (rowOK C 6 4) 80 8 512=true := by decide +kernel
theorem b4_88 : rect (rowOK C 6 4) 88 8 512=true := by decide +kernel
end WagonLeft.R06
