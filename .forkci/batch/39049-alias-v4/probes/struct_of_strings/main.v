import units

struct Name {
	first string
	rest  []string
}

type Degree = Name

fn main() {
	println(units.same(Degree(Name{'a', ['b']}), Degree(Name{'a', ['b']})))
	println(units.same(Degree(Name{'a', ['b']}), Degree(Name{'a', ['c']})))
	println(units.differ(Degree(Name{'a', ['b']}), Degree(Name{'a', ['c']})))
}
