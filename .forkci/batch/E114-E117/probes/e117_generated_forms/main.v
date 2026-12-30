@[generated]
module main

struct unknown {
	n int
}

fn make(n int) unknown {
	return unknown{
		n: n
	}
}

fn find(n int) ?unknown {
	return unknown{
		n: n
	}
}

fn main() {
	x := make(1)
	println(x.n)
	y := find(2) or { return }
	println(y.n)
	items := [make(3)]
	println(items[0].n)
	mut table := map[string]unknown{}
	table['a'] = make(4)
	println(table['a'].n)
	println(make(5))
}
