fn num(o ?int) int {
	return o or { -1 }
}

fn maybe(n int) ?int {
	if n < 0 {
		return none
	}
	return n
}

struct Cat {
	n int
}

type Value = Cat | int

struct Handler {
	call fn (?int) int = unsafe { nil }
}

fn main() {
	o := maybe(3)
	if o == none {
		return
	}
	h := Handler{
		call: fn (o ?int) int {
			return num(o) * 2
		}
	}
	println('${h.call(none)} ${h.call(4)} ${o + 1}')
}
