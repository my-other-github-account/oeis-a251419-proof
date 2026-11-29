import Left14Data
namespace WagonLeft.R14
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem prices : rect (priceOK C 14) 0 7 512 = true := by decide +kernel
theorem ini : (List.range 512).all (initOK C 14)=true := by decide +kernel
theorem b0_0 : rect (rowOK C 14 0) 0 8 512=true := by decide +kernel
theorem b0_8 : rect (rowOK C 14 0) 8 8 512=true := by decide +kernel
theorem b0_16 : rect (rowOK C 14 0) 16 8 512=true := by decide +kernel
theorem b0_24 : rect (rowOK C 14 0) 24 8 512=true := by decide +kernel
end WagonLeft.R14
