import Left01Data
namespace WagonLeft.R01
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_384 : rect (rowOK C 1 4) 384 8 512=true := by decide +kernel
theorem b4_392 : rect (rowOK C 1 4) 392 8 512=true := by decide +kernel
theorem b4_400 : rect (rowOK C 1 4) 400 8 512=true := by decide +kernel
theorem b4_408 : rect (rowOK C 1 4) 408 8 512=true := by decide +kernel
theorem b4_416 : rect (rowOK C 1 4) 416 8 512=true := by decide +kernel
theorem b4_424 : rect (rowOK C 1 4) 424 8 512=true := by decide +kernel
end WagonLeft.R01
