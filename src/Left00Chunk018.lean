import Left00Data
namespace WagonLeft.R00
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b1_64 : rect (rowOK C 0 1) 64 8 512=true := by decide +kernel
theorem b1_72 : rect (rowOK C 0 1) 72 8 512=true := by decide +kernel
theorem b1_80 : rect (rowOK C 0 1) 80 8 512=true := by decide +kernel
theorem b1_88 : rect (rowOK C 0 1) 88 8 512=true := by decide +kernel
theorem b1_96 : rect (rowOK C 0 1) 96 8 512=true := by decide +kernel
theorem b1_104 : rect (rowOK C 0 1) 104 8 512=true := by decide +kernel
end WagonLeft.R00
