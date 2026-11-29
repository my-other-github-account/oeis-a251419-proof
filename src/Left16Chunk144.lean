import Left16Data
namespace WagonLeft.R16
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_368 : rect (rowOK C 16 4) 368 8 512=true := by decide +kernel
theorem b4_376 : rect (rowOK C 16 4) 376 8 512=true := by decide +kernel
theorem b4_384 : rect (rowOK C 16 4) 384 8 512=true := by decide +kernel
theorem b4_392 : rect (rowOK C 16 4) 392 8 512=true := by decide +kernel
theorem b4_400 : rect (rowOK C 16 4) 400 8 512=true := by decide +kernel
theorem b4_408 : rect (rowOK C 16 4) 408 8 512=true := by decide +kernel
end WagonLeft.R16
