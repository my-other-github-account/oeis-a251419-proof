import Left10Data
namespace WagonLeft.R10
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b3_200 : rect (rowOK C 10 3) 200 8 512=true := by decide +kernel
theorem b3_208 : rect (rowOK C 10 3) 208 8 512=true := by decide +kernel
theorem b3_216 : rect (rowOK C 10 3) 216 8 512=true := by decide +kernel
theorem b3_224 : rect (rowOK C 10 3) 224 8 512=true := by decide +kernel
theorem b3_232 : rect (rowOK C 10 3) 232 8 512=true := by decide +kernel
theorem b3_240 : rect (rowOK C 10 3) 240 8 512=true := by decide +kernel
end WagonLeft.R10
