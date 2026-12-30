fn C.no_such_function() int
struct Command {}
fn (c Command) good() string { return 'good' }
fn (c Command) bad() string { return C.no_such_function().str() }
fn main() {
	$for m in Command.methods { $if m.name == 'good' { println(Command{}.$m()) } }
}
