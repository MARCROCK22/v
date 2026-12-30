import units

type Degree = f64

fn main() {
	println(f64(units.add_at([Degree(1), Degree(2.5)], Degree(4))))
}
