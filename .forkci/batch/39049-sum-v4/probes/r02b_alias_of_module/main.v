import lib

type Deg = f64

fn main() {
	println(Deg(2.5) == Deg(2.75))
	println(lib.same(lib.Deg(1.25), lib.Deg(1.75)))
}
