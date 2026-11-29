import Left08Data
namespace WagonLeft.R08
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b5_192 : rect (rowOK C 8 5) 192 3 512=true := by decide +kernel
end WagonLeft.R08
