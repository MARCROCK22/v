module main

import other

struct Box {
	s string
	k int
}

fn (b Box) conv() other.Box {
	return other.Box{
		n: b.k
	}
}

struct Hold {
	b other.Box
}

fn take(b other.Box) int {
	return b.n
}

fn main() {
	println(take(Box{ s: 'a', k: 3 }.conv()))
	h := Hold{
		b: Box{
			s: 'a'
			k: 4
		}.conv()
	}
	println(h.b.n)
	println(take(other.Box{ n: 1 }.up()))
	mut b := other.Box{}
	b = Box{'x', 5}.conv()
	println(b.n)
}
