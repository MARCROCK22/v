struct P {
	a int
	b string
}

struct Host {
	n int
}

fn (h Host) tagged(x int) string {
	return '${h.n}:${x}'
}

fn main() {
	h := Host{3}
	$for field in P.fields {
		f := h.tagged
		println(field.name + ' ' + f(1))
	}
}
