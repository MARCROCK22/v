import lib

struct Ban {
	n int
}

type Act = []lib.Ban | []Ban

fn text(a Act) string {
	return match a {
		[]lib.Ban { 'list of lib.Ban, ${a.len}' }
		[]Ban { 'list of Ban, ${a.len}' }
	}
}

fn main() {
	x := Act([lib.Ban{'ann'}])
	y := Act([Ban{1}, Ban{2}])
	println(x is []lib.Ban)
	println(y is []lib.Ban)
	println(x is []Ban)
	println(y is []Ban)
	println(text(x))
	println(text(y))
}
