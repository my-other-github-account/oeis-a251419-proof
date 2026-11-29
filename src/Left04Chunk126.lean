import Left04Data
namespace WagonLeft.R04
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_192 : rect (rowOK C 4 4) 192 8 512=true := by decide +kernel
theorem b4_200 : rect (rowOK C 4 4) 200 8 512=true := by decide +kernel
theorem b4_208 : rect (rowOK C 4 4) 208 8 512=true := by decide +kernel
theorem b4_216 : rect (rowOK C 4 4) 216 8 512=true := by decide +kernel
theorem b4_224 : rect (rowOK C 4 4) 224 8 512=true := by decide +kernel
theorem b4_232 : rect (rowOK C 4 4) 232 8 512=true := by decide +kernel
end WagonLeft.R04
