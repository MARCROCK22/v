module cmds
pub fn show[T](v T) { println(v) }
pub struct Command {}
pub fn (c Command) run() { show(1) }
