import Left17Data
namespace WagonLeft.R17
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b5_136 : rect (rowOK C 17 5) 136 8 512=true := by decide +kernel
end WagonLeft.R17
