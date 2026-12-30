import lib

type Act = lib.Bound[lib.Bound[int]] | lib.Free

fn main() {
	println(lib.pick(Act(lib.Bound[lib.Bound[int]]{ proto: lib.Bound[int]{ proto: 7 } }), 1))
	println(lib.pick(Act(lib.Free{}), 1))
}
