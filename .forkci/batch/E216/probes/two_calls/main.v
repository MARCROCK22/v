import lib

struct Zan {
	n int
}

type Act = lib.Bound[lib.Bound[Zan]] | lib.Free

fn main() {
	println(lib.pick(Act(lib.Bound[lib.Bound[Zan]]{ proto: lib.Bound[Zan]{ proto: Zan{ n: 7 } } }), Zan{}).n)
	println(lib.pick(Act(lib.Bound[lib.Bound[Zan]]{ proto: lib.Bound[Zan]{ proto: Zan{ n: 7 } } }), Zan{}).n)
}
