import Left04Data
namespace WagonLeft.R04
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b5_128 : rect (rowOK C 4 5) 128 8 512=true := by decide +kernel
theorem b5_136 : rect (rowOK C 4 5) 136 8 512=true := by decide +kernel
theorem b5_144 : rect (rowOK C 4 5) 144 8 512=true := by decide +kernel
theorem b5_152 : rect (rowOK C 4 5) 152 1 512=true := by decide +kernel
end WagonLeft.R04
