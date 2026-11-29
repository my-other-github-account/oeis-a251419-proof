import Left00
import Left01
import Left02
import Left03
import Left04
import Left05
import Left06
import Left07
import Left08
import Left09
import Left10
import Left11
import Left12
import Left13
import Left14
import Left15
import Left16
import Left17
namespace WagonLeft
theorem all_records : ∀ r < 18, WagonBoundary.Seed r := by
  intro r hr
  interval_cases r
  · exact R00.seed
  · exact R01.seed
  · exact R02.seed
  · exact R03.seed
  · exact R04.seed
  · exact R05.seed
  · exact R06.seed
  · exact R07.seed
  · exact R08.seed
  · exact R09.seed
  · exact R10.seed
  · exact R11.seed
  · exact R12.seed
  · exact R13.seed
  · exact R14.seed
  · exact R15.seed
  · exact R16.seed
  · exact R17.seed
#print axioms all_records
end WagonLeft
