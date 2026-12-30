import lib

struct Zan {
	n int
}

type Act = lib.Pair[Zan, lib.Mark] | lib.Free

fn main() {
	println(lib.pick(Act(lib.Pair[Zan, lib.Mark]{ left: Zan{ n: 7 } }), Zan{}).n)
}
