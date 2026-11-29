import Left10Data
namespace WagonLeft.R10
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_400 : rect (rowOK C 10 4) 400 8 512=true := by decide +kernel
theorem b4_408 : rect (rowOK C 10 4) 408 8 512=true := by decide +kernel
theorem b4_416 : rect (rowOK C 10 4) 416 8 512=true := by decide +kernel
theorem b4_424 : rect (rowOK C 10 4) 424 8 512=true := by decide +kernel
theorem b4_432 : rect (rowOK C 10 4) 432 8 512=true := by decide +kernel
theorem b4_440 : rect (rowOK C 10 4) 440 8 512=true := by decide +kernel
end WagonLeft.R10
