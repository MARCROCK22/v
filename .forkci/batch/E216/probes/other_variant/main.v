import lib

type Act = lib.Bound[lib.Bound[int]] | lib.Free

fn main() {
	println(lib.pick(Act(lib.Free{}), 1))
}
