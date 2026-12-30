struct Refs {
	l [2]&int
}

fn total(l [2]&int) int {
	return *l[0] + *l[1]
}

fn main() {
	mut a := [1, 2]
	for mut x in a {
		println(total([x, x]!))
		r := Refs{
			l: [x, x]!
		}
		x = 5
		println(*r.l[1])
	}
}
