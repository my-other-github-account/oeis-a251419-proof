import Left07Data
namespace WagonLeft.R07
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b3_168 : rect (rowOK C 7 3) 168 8 512=true := by decide +kernel
theorem b3_176 : rect (rowOK C 7 3) 176 8 512=true := by decide +kernel
theorem b3_184 : rect (rowOK C 7 3) 184 8 512=true := by decide +kernel
theorem b3_192 : rect (rowOK C 7 3) 192 8 512=true := by decide +kernel
theorem b3_200 : rect (rowOK C 7 3) 200 8 512=true := by decide +kernel
theorem b3_208 : rect (rowOK C 7 3) 208 8 512=true := by decide +kernel
end WagonLeft.R07
