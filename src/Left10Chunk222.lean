import Left10Data
namespace WagonLeft.R10
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b5_192 : rect (rowOK C 10 5) 192 8 512=true := by decide +kernel
theorem b5_200 : rect (rowOK C 10 5) 200 8 512=true := by decide +kernel
theorem b5_208 : rect (rowOK C 10 5) 208 8 512=true := by decide +kernel
theorem b5_216 : rect (rowOK C 10 5) 216 8 512=true := by decide +kernel
theorem b5_224 : rect (rowOK C 10 5) 224 8 512=true := by decide +kernel
theorem b5_232 : rect (rowOK C 10 5) 232 8 512=true := by decide +kernel
end WagonLeft.R10
