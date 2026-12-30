import lists

struct P {
	x int
}

fn (p P) str() string {
	return 'P${p.x}'
}

fn main() {
	println('${lists.wrap(P{1})[..1]}')
	println(lists.wrap(P{2})[1..].str())
}
