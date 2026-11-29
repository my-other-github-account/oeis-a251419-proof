import WagonLeft
namespace WagonLeft.R15
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def sz : Nat → Nat
  | 0 => 0x39
  | 1 => 0x64
  | 2 => 0x18
  | 3 => 0x27
  | 4 => 0x16
  | 5 => 0x16
  | 6 => 0x0
  | _ => 0
def tab : Nat → Nat
  | 0 => 0xf00600400e40000400e00e00400d00600400cc0000400c80200400c61000400c41000400c21800400c01e00400b00600400a40000400a00e004009c00004009802004009400004009006004008c2000400882200400863000400843000400823800400803e00400710600400650000400610e004005106004004d0000400490200400471000400451000400431800400411e004003d80004003982004003580004003186004002d8000400298200400258000400218e004001fc0004001dc0004001bc00040019c20040017c00040015c00040013c00040011c6004000fe0004000de0004000be00040009e20040007f00040005f00040003f80040001fe0040
  | 1 => 0x1fe0004371fc00043e1fa0004371f800043e1f60004371f400043e1f200043e1f000043e1ee0004371ec00043e1ea0004371e800043e1e600043e1e200043e1e00404451e00004451de0004371dc00043e1da0004371d800043e1d60004371d400043e1d200043e1d000043e1c600043e1c200043e1c00804451c00404451c00004451be0004371bc00043e1ba0004371b800043e1b60004371b400043e1b200043e1b000043e1ae0004371ac00043e1aa0004371a800043e1a600043e1a200043e1a00404451a000044518e00043e18a00043e18600043e18210044518200044518008044517e00043717c00043e17a00043717800043e17600043717400043e17200043e17000043e16e00043716c00043e16a00043716800043e16600043e16200043e16004044516000044515e00043715c00043e15a00043715800043e15600043715400043e15200043e15000043e14600043e14200043e14008044514004044514000044513e00043e13a00043e13600043e12e00043e12a00043e11e00043e11a00043e11800044511600043e11000044510e00043e10a00043e10800044510620044510600044510220044510210044510200044510020044c10008044c
  | 2 => 0x401004480200004480104404480104204480080004480066004480060004480046004480043004480041004480040004480026004480020004480007c044800072044800070044800066044800062044f00040044f0001e04480001c044800006044800004044f00000044f
  | 3 => 0x1f006443f1d006443f1cc00443f1c610443f1c218443f1b006443f19c00443f19400443f19200443f18c20443f18630443f18238443f1803c444617006443f15006443f14c00443f14610443f14218443f13c00443f13802443f13400443f13200443f13006443f12c00443f12802443f12600443f12208443f11c40443f11440443f11240443f10e60443f10c60443f10a60443f10670443f10278443f1007e44461007c44461007244461004e4446
  | 4 => 0x238004442228004442220044449220004449208404449208004449202404449202004449200444450078004442068004442058004442040004449038004442028004442020044449020004449008404449008004449002404449002004449000444450
  | 5 => 0x240024447210c44447210864447200fc4447200f24447200ce4447200c244472009e444720082444e041024447011c44447011864447001fc4447001f24447001ce4447001c244470019e444700182444e000fc4449000f24449000ce4449000c24449
  | 6 => 0x0
  | _ => 0
def price : Nat → Nat
  | 0 => 0xc0c0c040
  | 1 => 0xc0c0c0c0c0c0c0c0c0c0c040c0c0c0c0
  | 2 => 0xc0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c040c0c0c0c0
  | 3 => 0xc0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c040c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0
  | 4 => 0xc0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c040c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0
  | 5 => 0xc0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c040c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0
  | 6 => 0xc0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c040c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0
  | _ => 0
def C : Cert := ⟨sz,tab,price⟩
private theorem prices : rect (priceOK C 15) 0 7 512 = true := by decide +kernel
private theorem ini : (List.range 512).all (initOK C 15)=true := by decide +kernel
private theorem b0_0 : rect (rowOK C 15 0) 0 8 512=true := by decide +kernel
private theorem b0_8 : rect (rowOK C 15 0) 8 8 512=true := by decide +kernel
private theorem b0_16 : rect (rowOK C 15 0) 16 8 512=true := by decide +kernel
private theorem b0_24 : rect (rowOK C 15 0) 24 8 512=true := by decide +kernel
private theorem b0_32 : rect (rowOK C 15 0) 32 8 512=true := by decide +kernel
private theorem b0_40 : rect (rowOK C 15 0) 40 8 512=true := by decide +kernel
private theorem b0_48 : rect (rowOK C 15 0) 48 8 512=true := by decide +kernel
private theorem b0_56 : rect (rowOK C 15 0) 56 1 512=true := by decide +kernel
private theorem b1_0 : rect (rowOK C 15 1) 0 8 512=true := by decide +kernel
private theorem b1_8 : rect (rowOK C 15 1) 8 8 512=true := by decide +kernel
private theorem b1_16 : rect (rowOK C 15 1) 16 8 512=true := by decide +kernel
private theorem b1_24 : rect (rowOK C 15 1) 24 8 512=true := by decide +kernel
private theorem b1_32 : rect (rowOK C 15 1) 32 8 512=true := by decide +kernel
private theorem b1_40 : rect (rowOK C 15 1) 40 8 512=true := by decide +kernel
private theorem b1_48 : rect (rowOK C 15 1) 48 8 512=true := by decide +kernel
private theorem b1_56 : rect (rowOK C 15 1) 56 8 512=true := by decide +kernel
private theorem b1_64 : rect (rowOK C 15 1) 64 8 512=true := by decide +kernel
private theorem b1_72 : rect (rowOK C 15 1) 72 8 512=true := by decide +kernel
private theorem b1_80 : rect (rowOK C 15 1) 80 8 512=true := by decide +kernel
private theorem b1_88 : rect (rowOK C 15 1) 88 8 512=true := by decide +kernel
private theorem b1_96 : rect (rowOK C 15 1) 96 4 512=true := by decide +kernel
private theorem b2_0 : rect (rowOK C 15 2) 0 8 512=true := by decide +kernel
private theorem b2_8 : rect (rowOK C 15 2) 8 8 512=true := by decide +kernel
private theorem b2_16 : rect (rowOK C 15 2) 16 8 512=true := by decide +kernel
private theorem b3_0 : rect (rowOK C 15 3) 0 8 512=true := by decide +kernel
private theorem b3_8 : rect (rowOK C 15 3) 8 8 512=true := by decide +kernel
private theorem b3_16 : rect (rowOK C 15 3) 16 8 512=true := by decide +kernel
private theorem b3_24 : rect (rowOK C 15 3) 24 8 512=true := by decide +kernel
private theorem b3_32 : rect (rowOK C 15 3) 32 7 512=true := by decide +kernel
private theorem b4_0 : rect (rowOK C 15 4) 0 8 512=true := by decide +kernel
private theorem b4_8 : rect (rowOK C 15 4) 8 8 512=true := by decide +kernel
private theorem b4_16 : rect (rowOK C 15 4) 16 6 512=true := by decide +kernel
private theorem b5_0 : rect (rowOK C 15 5) 0 8 512=true := by decide +kernel
private theorem b5_8 : rect (rowOK C 15 5) 8 8 512=true := by decide +kernel
private theorem b5_16 : rect (rowOK C 15 5) 16 6 512=true := by decide +kernel
theorem seed : Seed 15 := by
  apply sound (C:=C) (by decide) (by decide) (fun j hj s hs => of_rect prices (by omega) hj hs) (by simpa using ini)
  intro j hj i hi c hc; interval_cases j
  · change i<57 at hi
    by_cases h0 : i<8
    · exact of_rect b0_0 (by omega) (by omega) hc
    by_cases h8 : i<16
    · exact of_rect b0_8 (by omega) (by omega) hc
    by_cases h16 : i<24
    · exact of_rect b0_16 (by omega) (by omega) hc
    by_cases h24 : i<32
    · exact of_rect b0_24 (by omega) (by omega) hc
    by_cases h32 : i<40
    · exact of_rect b0_32 (by omega) (by omega) hc
    by_cases h40 : i<48
    · exact of_rect b0_40 (by omega) (by omega) hc
    by_cases h48 : i<56
    · exact of_rect b0_48 (by omega) (by omega) hc
    exact of_rect b0_56 (by omega) (by omega) hc
  · change i<100 at hi
    by_cases h0 : i<8
    · exact of_rect b1_0 (by omega) (by omega) hc
    by_cases h8 : i<16
    · exact of_rect b1_8 (by omega) (by omega) hc
    by_cases h16 : i<24
    · exact of_rect b1_16 (by omega) (by omega) hc
    by_cases h24 : i<32
    · exact of_rect b1_24 (by omega) (by omega) hc
    by_cases h32 : i<40
    · exact of_rect b1_32 (by omega) (by omega) hc
    by_cases h40 : i<48
    · exact of_rect b1_40 (by omega) (by omega) hc
    by_cases h48 : i<56
    · exact of_rect b1_48 (by omega) (by omega) hc
    by_cases h56 : i<64
    · exact of_rect b1_56 (by omega) (by omega) hc
    by_cases h64 : i<72
    · exact of_rect b1_64 (by omega) (by omega) hc
    by_cases h72 : i<80
    · exact of_rect b1_72 (by omega) (by omega) hc
    by_cases h80 : i<88
    · exact of_rect b1_80 (by omega) (by omega) hc
    by_cases h88 : i<96
    · exact of_rect b1_88 (by omega) (by omega) hc
    exact of_rect b1_96 (by omega) (by omega) hc
  · change i<24 at hi
    by_cases h0 : i<8
    · exact of_rect b2_0 (by omega) (by omega) hc
    by_cases h8 : i<16
    · exact of_rect b2_8 (by omega) (by omega) hc
    exact of_rect b2_16 (by omega) (by omega) hc
  · change i<39 at hi
    by_cases h0 : i<8
    · exact of_rect b3_0 (by omega) (by omega) hc
    by_cases h8 : i<16
    · exact of_rect b3_8 (by omega) (by omega) hc
    by_cases h16 : i<24
    · exact of_rect b3_16 (by omega) (by omega) hc
    by_cases h24 : i<32
    · exact of_rect b3_24 (by omega) (by omega) hc
    exact of_rect b3_32 (by omega) (by omega) hc
  · change i<22 at hi
    by_cases h0 : i<8
    · exact of_rect b4_0 (by omega) (by omega) hc
    by_cases h8 : i<16
    · exact of_rect b4_8 (by omega) (by omega) hc
    exact of_rect b4_16 (by omega) (by omega) hc
  · change i<22 at hi
    by_cases h0 : i<8
    · exact of_rect b5_0 (by omega) (by omega) hc
    by_cases h8 : i<16
    · exact of_rect b5_8 (by omega) (by omega) hc
    exact of_rect b5_16 (by omega) (by omega) hc
#print axioms seed
end WagonLeft.R15
