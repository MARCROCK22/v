struct Item {
	n int
}

type Ref = &Item

fn run[T](mut xs []T, other T) []T {
	mut seen := []T{}
	for mut x in xs {
		old := x
		n := 1
		x = unsafe { other }
		if n == 1 {
			seen << old
			seen << x
		}
	}
	return seen
}

fn main() {
	a := &Item{1}
	b := &Item{2}
	mut refs := [a]
	println(run[&Item](mut refs, b).map(it.n))
	mut names := [Ref(a)]
	println(run[Ref](mut names, Ref(b)).map(it.n))
	mut raw := [voidptr(1)]
	println(run[voidptr](mut raw, voidptr(2)).map(u64(it)))
	mut items := [Item{1}]
	println(run[Item](mut items, Item{2}).map(it.n))
}
