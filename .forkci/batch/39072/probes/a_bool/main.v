type Items = []bool

fn main() {
	mut a := Items([true, false])
	println(!a.last() && a.first())
}
