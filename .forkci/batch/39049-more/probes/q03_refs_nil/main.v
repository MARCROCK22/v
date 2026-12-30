struct Command {
	n int
}

fn (a Command) == (b Command) bool {
	return a.n % 10 == b.n % 10
}

struct Node {
	p &Command = unsafe { nil }
}

fn main() {
	// USED: _ = Command{1} == Command{3}
	a, b, c := Node{}, Node{}, Node{&Command{2}}
	$for f in Node.fields {
		r := a.$(f.name) == b.$(f.name)
		println(r)
		s := a.$(f.name) == c.$(f.name)
		println(s)
	}
}
