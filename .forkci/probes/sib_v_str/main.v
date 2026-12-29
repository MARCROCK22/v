fn show[T](value T) { println(value) }
struct Command {}
struct Two {}
fn (c Command) str() string { show('in str') return 'cmd' }
type Sum = Command | Two
fn main() { s := Sum(Command{}) $for v in Sum.variants { if s is v { println(s) } } }
