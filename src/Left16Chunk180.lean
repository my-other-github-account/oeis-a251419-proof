import Left16Data
namespace WagonLeft.R16
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b5_152 : rect (rowOK C 16 5) 152 8 512=true := by decide +kernel
theorem b5_160 : rect (rowOK C 16 5) 160 8 512=true := by decide +kernel
theorem b5_168 : rect (rowOK C 16 5) 168 8 512=true := by decide +kernel
theorem b5_176 : rect (rowOK C 16 5) 176 8 512=true := by decide +kernel
theorem b5_184 : rect (rowOK C 16 5) 184 8 512=true := by decide +kernel
theorem b5_192 : rect (rowOK C 16 5) 192 8 512=true := by decide +kernel
end WagonLeft.R16
