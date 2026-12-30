struct P {
	list []int
}

fn all() []int {
	return [1, 2, 3]
}

fn maybe() ![]int {
	return [1, 2, 3]
}

fn main() {
	a := [10, 20, 30, 40]
	i := 2
	n := [0, 1, 2]
	m := {'k': a}
	p := P{ list: a }
	println(a[i -1])
	println((a)[i -1])
	println(a[n[i -1] -1 + 1])
	println(m['k'][i -1])
	println(p.list[i -1])
	println([1, 2, 3][i -1])
	println(all()[i -1])
	println(maybe()![i -1])
	println('hello'[i -1].ascii_str())
	println(a[i -1..])
	println(a[..i -1])
	println(a[i -1] -a[i -2])
}
