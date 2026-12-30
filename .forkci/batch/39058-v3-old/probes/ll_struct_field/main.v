fn next(n int) int {
	return n + 1
}

fn num(o ?int) int {
	return o or { -1 }
}

struct Handler {
	f fn (o ?int) int = unsafe { nil }
}

fn main() {
	h := Handler{
		f: fn (o ?int) int {
			if o == none {
				return -5
			}
			return o + 1
		}
	}
	println(h.f(3))
	m := {
		'a': fn (o ?int) int {
			if o == none {
				return -5
			}
			return o * 2
		}
	}
	f := m['a'] or { return }
	println(f(4))
}
