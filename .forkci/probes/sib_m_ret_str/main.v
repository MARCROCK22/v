fn show[T](value T) { println(value) }
struct Res {}
fn (r Res) str() string { show('in str') return 'res' }
struct Command {}
fn (c Command) run() Res { return Res{} }
fn main() { $for method in Command.methods { r := Command{}.$method() println(r) } }
