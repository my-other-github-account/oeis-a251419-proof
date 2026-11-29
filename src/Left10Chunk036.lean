import Left10Data
namespace WagonLeft.R10
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b1_176 : rect (rowOK C 10 1) 176 8 512=true := by decide +kernel
theorem b1_184 : rect (rowOK C 10 1) 184 8 512=true := by decide +kernel
theorem b1_192 : rect (rowOK C 10 1) 192 8 512=true := by decide +kernel
theorem b1_200 : rect (rowOK C 10 1) 200 8 512=true := by decide +kernel
theorem b1_208 : rect (rowOK C 10 1) 208 8 512=true := by decide +kernel
theorem b1_216 : rect (rowOK C 10 1) 216 8 512=true := by decide +kernel
end WagonLeft.R10
