fn show[T](value T) string {
	return "show ${value}"
}

struct S {}
fn (s S) good() string { return 'good' }
fn (s S) bad() string { return show('bad') }
fn main() { $for m in S.methods { $if m.name == 'good' { println(S{}.$m()) } } }
