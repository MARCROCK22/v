import cmdslib
fn main() { $for m in cmdslib.Command.methods { $if m.name == 'run' { cmdslib.Command{ n: 6 }.$m() } } }
