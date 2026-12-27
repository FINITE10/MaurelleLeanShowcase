def stripSpaces (s : String) : String :=
  String.ofList (s.toList.filter (fun c => c != ' ' && c != '\t' && c != '\r' && c != '\n'))

def isApprovedAxiom (ax : String) : Bool :=
  ax == "propext" || ax == "Classical.choice" || ax == "Quot.sound"

def auditAxiomTokens (tokens : List String) : Bool :=
  tokens.all (fun t => t.isEmpty || isApprovedAxiom t)

def main (args : List String) : IO UInt32 := do
  match args with
  | ["audit", axCsv] =>
    let parts := (axCsv.splitOn ",").map stripSpaces
    if auditAxiomTokens parts then
      IO.println "[NATIVE-LEAN-VERIFIER] PASS: 0 sorryAx, all axioms approved."
      return 0
    else
      IO.eprintln "[NATIVE-LEAN-VERIFIER] BLOCKED: unapproved axiom detected!"
      return 1
  | _ =>
    IO.println "Usage: maurelle_verifier.exe audit <comma-separated-axioms>"
    return 2
