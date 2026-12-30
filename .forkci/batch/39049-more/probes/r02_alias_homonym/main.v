import lib

type Deg = f64

fn main() {
	println(lib.same(Deg(1.25), Deg(1.25)))
	println(lib.same(Deg(1.25), Deg(1.75)))
}
