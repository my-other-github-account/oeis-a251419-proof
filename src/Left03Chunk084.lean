import Left03Data
namespace WagonLeft.R03
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b3_128 : rect (rowOK C 3 3) 128 8 512=true := by decide +kernel
theorem b3_136 : rect (rowOK C 3 3) 136 8 512=true := by decide +kernel
theorem b3_144 : rect (rowOK C 3 3) 144 8 512=true := by decide +kernel
theorem b3_152 : rect (rowOK C 3 3) 152 8 512=true := by decide +kernel
theorem b3_160 : rect (rowOK C 3 3) 160 8 512=true := by decide +kernel
theorem b3_168 : rect (rowOK C 3 3) 168 8 512=true := by decide +kernel
end WagonLeft.R03
