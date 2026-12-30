import json2
import time

struct Deg {
	n int
}

fn (a Deg) == (b Deg) bool {
	return a.n % 360 == b.n % 360
}

struct App {
	t time.Time @[omitempty]
	e time.Time @[omitempty]
	z time.Time @[omitempty]
	d Deg       @[omitempty]
	k int
}

fn main() {
	// USED: _ = time.unix(0) == time.unix(1) && Deg{1} == Deg{2}
	println(json2.encode(App{ t: time.unix(5), e: time.unix(0), d: Deg{360}, k: 1 }))
}
