import Left02Data
namespace WagonLeft.R02
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b5_144 : rect (rowOK C 2 5) 144 1 512=true := by decide +kernel
end WagonLeft.R02
