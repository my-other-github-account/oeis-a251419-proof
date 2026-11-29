import Left03Data
namespace WagonLeft.R03
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b5_128 : rect (rowOK C 3 5) 128 8 512=true := by decide +kernel
theorem b5_136 : rect (rowOK C 3 5) 136 5 512=true := by decide +kernel
end WagonLeft.R03
