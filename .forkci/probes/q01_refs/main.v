struct Command {
	n int
}

fn (a Command) == (b Command) bool {
	return a.n % 10 == b.n % 10
}

struct Holder {
	p &Command
}

fn main() {
	// USED: _ = Command{1} == Command{3}
	x, y, z := &Command{2}, &Command{12}, &Command{3}
	h, k, l := Holder{x}, Holder{y}, Holder{z}
	$for f in Holder.fields {
		r := h.$(f.name) == k.$(f.name)
		s := h.$(f.name) == l.$(f.name)
		t := h.$(f.name) == h.$(f.name)
		println('for ${r} ${s} ${t}')
	}
}
