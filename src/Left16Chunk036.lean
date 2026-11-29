import Left16Data
namespace WagonLeft.R16
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b1_184 : rect (rowOK C 16 1) 184 8 512=true := by decide +kernel
theorem b1_192 : rect (rowOK C 16 1) 192 8 512=true := by decide +kernel
theorem b1_200 : rect (rowOK C 16 1) 200 8 512=true := by decide +kernel
theorem b1_208 : rect (rowOK C 16 1) 208 8 512=true := by decide +kernel
theorem b1_216 : rect (rowOK C 16 1) 216 8 512=true := by decide +kernel
theorem b1_224 : rect (rowOK C 16 1) 224 8 512=true := by decide +kernel
end WagonLeft.R16
