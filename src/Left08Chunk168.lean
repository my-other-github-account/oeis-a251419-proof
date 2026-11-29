import Left08Data
namespace WagonLeft.R08
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_408 : rect (rowOK C 8 4) 408 8 512=true := by decide +kernel
theorem b4_416 : rect (rowOK C 8 4) 416 8 512=true := by decide +kernel
theorem b4_424 : rect (rowOK C 8 4) 424 8 512=true := by decide +kernel
theorem b4_432 : rect (rowOK C 8 4) 432 8 512=true := by decide +kernel
theorem b4_440 : rect (rowOK C 8 4) 440 8 512=true := by decide +kernel
theorem b4_448 : rect (rowOK C 8 4) 448 7 512=true := by decide +kernel
end WagonLeft.R08
