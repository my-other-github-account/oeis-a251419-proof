import Left14Data
namespace WagonLeft.R14
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_608 : rect (rowOK C 14 4) 608 8 512=true := by decide +kernel
theorem b4_616 : rect (rowOK C 14 4) 616 8 512=true := by decide +kernel
theorem b4_624 : rect (rowOK C 14 4) 624 8 512=true := by decide +kernel
theorem b4_632 : rect (rowOK C 14 4) 632 8 512=true := by decide +kernel
theorem b4_640 : rect (rowOK C 14 4) 640 2 512=true := by decide +kernel
theorem b5_0 : rect (rowOK C 14 5) 0 8 512=true := by decide +kernel
end WagonLeft.R14
