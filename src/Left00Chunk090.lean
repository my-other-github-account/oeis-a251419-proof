import Left00Data
namespace WagonLeft.R00
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_40 : rect (rowOK C 0 4) 40 8 512=true := by decide +kernel
theorem b4_48 : rect (rowOK C 0 4) 48 8 512=true := by decide +kernel
theorem b4_56 : rect (rowOK C 0 4) 56 8 512=true := by decide +kernel
theorem b4_64 : rect (rowOK C 0 4) 64 8 512=true := by decide +kernel
theorem b4_72 : rect (rowOK C 0 4) 72 8 512=true := by decide +kernel
theorem b4_80 : rect (rowOK C 0 4) 80 8 512=true := by decide +kernel
end WagonLeft.R00
