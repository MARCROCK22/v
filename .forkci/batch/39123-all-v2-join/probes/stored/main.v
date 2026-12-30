fn kind[A, B]() string {
	return '${A.name} ${B.name}'
}

fn one[A]() string {
	return A.name
}

fn call(f fn () string) string {
	return f()
}

struct Keep {
	f fn () string = one[[]bool]
}

const saved = one[[]u8]

fn make() fn () string {
	return one[[]f64]
}

fn main() {
	k := Keep{
		f: one[[]int]
	}
	println(k.f())
	list := [one[[]int], one[[]string]]
	println(list[1]())
	m := {
		'a': one[map[string]int]
	}
	println(m['a']())
	println(make()())
	println(saved())
}
