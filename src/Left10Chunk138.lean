import Left10Data
namespace WagonLeft.R10
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_160 : rect (rowOK C 10 4) 160 8 512=true := by decide +kernel
theorem b4_168 : rect (rowOK C 10 4) 168 8 512=true := by decide +kernel
theorem b4_176 : rect (rowOK C 10 4) 176 8 512=true := by decide +kernel
theorem b4_184 : rect (rowOK C 10 4) 184 8 512=true := by decide +kernel
theorem b4_192 : rect (rowOK C 10 4) 192 8 512=true := by decide +kernel
theorem b4_200 : rect (rowOK C 10 4) 200 8 512=true := by decide +kernel
end WagonLeft.R10
