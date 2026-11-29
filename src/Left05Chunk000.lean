import Left05Data
namespace WagonLeft.R05
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem prices : rect (priceOK C 5) 0 7 512 = true := by decide +kernel
theorem ini : (List.range 512).all (initOK C 5)=true := by decide +kernel
theorem b0_0 : rect (rowOK C 5 0) 0 8 512=true := by decide +kernel
theorem b0_8 : rect (rowOK C 5 0) 8 8 512=true := by decide +kernel
theorem b0_16 : rect (rowOK C 5 0) 16 8 512=true := by decide +kernel
theorem b0_24 : rect (rowOK C 5 0) 24 8 512=true := by decide +kernel
end WagonLeft.R05
