interface Getter {
	get() int
}

type Num = int

fn (n Num) get() int {
	return int(n)
}

fn main() {
	mut xs := [Getter(Num(4))]
	for mut x in xs {
		if mut x is Num {
			old := x
			n := 1
			println(int(old) + n)
		}
	}
}
