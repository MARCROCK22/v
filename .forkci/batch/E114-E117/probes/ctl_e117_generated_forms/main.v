@[generated]
module main

struct known {
	n int
}

fn make(n int) known {
	return known{
		n: n
	}
}

fn find(n int) ?known {
	return known{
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
	mut table := map[string]known{}
	table['a'] = make(4)
	println(table['a'].n)
	println(make(5))
}
