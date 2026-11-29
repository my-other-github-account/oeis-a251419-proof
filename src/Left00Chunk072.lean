import Left00Data
namespace WagonLeft.R00
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b3_128 : rect (rowOK C 0 3) 128 8 512=true := by decide +kernel
theorem b3_136 : rect (rowOK C 0 3) 136 8 512=true := by decide +kernel
theorem b3_144 : rect (rowOK C 0 3) 144 8 512=true := by decide +kernel
theorem b3_152 : rect (rowOK C 0 3) 152 8 512=true := by decide +kernel
theorem b3_160 : rect (rowOK C 0 3) 160 8 512=true := by decide +kernel
theorem b3_168 : rect (rowOK C 0 3) 168 8 512=true := by decide +kernel
end WagonLeft.R00
