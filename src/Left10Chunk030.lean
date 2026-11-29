import Left10Data
namespace WagonLeft.R10
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b1_128 : rect (rowOK C 10 1) 128 8 512=true := by decide +kernel
theorem b1_136 : rect (rowOK C 10 1) 136 8 512=true := by decide +kernel
theorem b1_144 : rect (rowOK C 10 1) 144 8 512=true := by decide +kernel
theorem b1_152 : rect (rowOK C 10 1) 152 8 512=true := by decide +kernel
theorem b1_160 : rect (rowOK C 10 1) 160 8 512=true := by decide +kernel
theorem b1_168 : rect (rowOK C 10 1) 168 8 512=true := by decide +kernel
end WagonLeft.R10
