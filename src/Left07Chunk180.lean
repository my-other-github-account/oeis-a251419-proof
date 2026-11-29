import Left07Data
namespace WagonLeft.R07
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_680 : rect (rowOK C 7 4) 680 8 512=true := by decide +kernel
theorem b4_688 : rect (rowOK C 7 4) 688 8 512=true := by decide +kernel
theorem b4_696 : rect (rowOK C 7 4) 696 8 512=true := by decide +kernel
theorem b4_704 : rect (rowOK C 7 4) 704 8 512=true := by decide +kernel
theorem b4_712 : rect (rowOK C 7 4) 712 8 512=true := by decide +kernel
theorem b4_720 : rect (rowOK C 7 4) 720 8 512=true := by decide +kernel
end WagonLeft.R07
