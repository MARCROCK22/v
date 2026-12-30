import lib

struct Bound[T] {
	other T
}

struct Zan {
	n int
}

type Act = lib.Bound[Zan] | lib.Free

fn main() {
	println(lib.pick(Act(lib.Bound[Zan]{ proto: Zan{ n: 7 } }), Zan{}).n)
	println(Bound[int]{ other: 8 }.other)
}
