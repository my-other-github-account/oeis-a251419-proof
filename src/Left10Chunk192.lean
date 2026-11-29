import Left10Data
namespace WagonLeft.R10
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_592 : rect (rowOK C 10 4) 592 8 512=true := by decide +kernel
theorem b4_600 : rect (rowOK C 10 4) 600 8 512=true := by decide +kernel
theorem b4_608 : rect (rowOK C 10 4) 608 8 512=true := by decide +kernel
theorem b4_616 : rect (rowOK C 10 4) 616 8 512=true := by decide +kernel
theorem b4_624 : rect (rowOK C 10 4) 624 8 512=true := by decide +kernel
theorem b4_632 : rect (rowOK C 10 4) 632 1 512=true := by decide +kernel
end WagonLeft.R10
