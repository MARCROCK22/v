import lib
import dep

struct Zan {
	n int
}

type Act = dep.Crate[Zan] | lib.Free

fn main() {
	println(lib.pick(Act(dep.Crate[Zan]{ item: Zan{ n: 7 } }), Zan{}).n)
}
