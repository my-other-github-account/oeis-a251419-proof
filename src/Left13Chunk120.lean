import Left13Data
namespace WagonLeft.R13
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_152 : rect (rowOK C 13 4) 152 8 512=true := by decide +kernel
theorem b4_160 : rect (rowOK C 13 4) 160 8 512=true := by decide +kernel
theorem b4_168 : rect (rowOK C 13 4) 168 8 512=true := by decide +kernel
theorem b4_176 : rect (rowOK C 13 4) 176 8 512=true := by decide +kernel
theorem b4_184 : rect (rowOK C 13 4) 184 8 512=true := by decide +kernel
theorem b4_192 : rect (rowOK C 13 4) 192 8 512=true := by decide +kernel
end WagonLeft.R13
