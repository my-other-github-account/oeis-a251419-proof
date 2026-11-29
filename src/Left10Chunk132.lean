import Left10Data
namespace WagonLeft.R10
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_112 : rect (rowOK C 10 4) 112 8 512=true := by decide +kernel
theorem b4_120 : rect (rowOK C 10 4) 120 8 512=true := by decide +kernel
theorem b4_128 : rect (rowOK C 10 4) 128 8 512=true := by decide +kernel
theorem b4_136 : rect (rowOK C 10 4) 136 8 512=true := by decide +kernel
theorem b4_144 : rect (rowOK C 10 4) 144 8 512=true := by decide +kernel
theorem b4_152 : rect (rowOK C 10 4) 152 8 512=true := by decide +kernel
end WagonLeft.R10
