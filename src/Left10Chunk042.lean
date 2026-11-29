import Left10Data
namespace WagonLeft.R10
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b1_224 : rect (rowOK C 10 1) 224 8 512=true := by decide +kernel
theorem b1_232 : rect (rowOK C 10 1) 232 8 512=true := by decide +kernel
theorem b1_240 : rect (rowOK C 10 1) 240 8 512=true := by decide +kernel
theorem b1_248 : rect (rowOK C 10 1) 248 8 512=true := by decide +kernel
theorem b1_256 : rect (rowOK C 10 1) 256 8 512=true := by decide +kernel
theorem b1_264 : rect (rowOK C 10 1) 264 8 512=true := by decide +kernel
end WagonLeft.R10
