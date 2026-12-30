import units

struct Name {
	x int
}

fn main() {
	println(units.count(Name{1}, Name{2}))
}
