import Left00Data
namespace WagonLeft.R00
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b1_208 : rect (rowOK C 0 1) 208 8 512=true := by decide +kernel
theorem b1_216 : rect (rowOK C 0 1) 216 8 512=true := by decide +kernel
theorem b1_224 : rect (rowOK C 0 1) 224 8 512=true := by decide +kernel
theorem b1_232 : rect (rowOK C 0 1) 232 8 512=true := by decide +kernel
theorem b1_240 : rect (rowOK C 0 1) 240 8 512=true := by decide +kernel
theorem b1_248 : rect (rowOK C 0 1) 248 8 512=true := by decide +kernel
end WagonLeft.R00
