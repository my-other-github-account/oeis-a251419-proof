import Left16Data
namespace WagonLeft.R16
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b5_200 : rect (rowOK C 16 5) 200 7 512=true := by decide +kernel
end WagonLeft.R16
