import Left08Data
namespace WagonLeft.R08
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_120 : rect (rowOK C 8 4) 120 8 512=true := by decide +kernel
theorem b4_128 : rect (rowOK C 8 4) 128 8 512=true := by decide +kernel
theorem b4_136 : rect (rowOK C 8 4) 136 8 512=true := by decide +kernel
theorem b4_144 : rect (rowOK C 8 4) 144 8 512=true := by decide +kernel
theorem b4_152 : rect (rowOK C 8 4) 152 8 512=true := by decide +kernel
theorem b4_160 : rect (rowOK C 8 4) 160 8 512=true := by decide +kernel
end WagonLeft.R08
