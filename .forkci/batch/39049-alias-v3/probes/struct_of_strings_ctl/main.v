import units

struct Name {
	first string
	rest  []string
}

type MyDegree = Name

fn main() {
	println(units.same(MyDegree(Name{'a', ['b']}), MyDegree(Name{'a', ['b']})))
	println(units.same(MyDegree(Name{'a', ['b']}), MyDegree(Name{'a', ['c']})))
	println(units.differ(MyDegree(Name{'a', ['b']}), MyDegree(Name{'a', ['c']})))
}
