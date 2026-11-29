import Left03Data
namespace WagonLeft.R03
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b1_144 : rect (rowOK C 3 1) 144 8 512=true := by decide +kernel
theorem b1_152 : rect (rowOK C 3 1) 152 8 512=true := by decide +kernel
theorem b1_160 : rect (rowOK C 3 1) 160 8 512=true := by decide +kernel
theorem b1_168 : rect (rowOK C 3 1) 168 8 512=true := by decide +kernel
theorem b1_176 : rect (rowOK C 3 1) 176 8 512=true := by decide +kernel
theorem b1_184 : rect (rowOK C 3 1) 184 8 512=true := by decide +kernel
end WagonLeft.R03
