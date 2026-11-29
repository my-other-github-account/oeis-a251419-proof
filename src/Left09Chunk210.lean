import Left09Data
namespace WagonLeft.R09
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_808 : rect (rowOK C 9 4) 808 8 512=true := by decide +kernel
theorem b4_816 : rect (rowOK C 9 4) 816 8 512=true := by decide +kernel
theorem b4_824 : rect (rowOK C 9 4) 824 8 512=true := by decide +kernel
theorem b4_832 : rect (rowOK C 9 4) 832 8 512=true := by decide +kernel
theorem b4_840 : rect (rowOK C 9 4) 840 8 512=true := by decide +kernel
theorem b4_848 : rect (rowOK C 9 4) 848 8 512=true := by decide +kernel
end WagonLeft.R09
