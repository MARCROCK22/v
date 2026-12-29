module main
import cmds
fn main() { $for method in cmds.Command.methods { cmds.Command{}.$method() } }
