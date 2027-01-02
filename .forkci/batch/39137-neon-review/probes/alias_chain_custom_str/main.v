type Inner = [2]int
type Outer = Inner

fn (p Inner) str() string {
	return 'in(${p[0]},${p[1]})'
}

fn make_outer() Outer {
	return Outer(Inner([6, 7]!))
}

const outer_const = make_outer()

fn main() {
	println('${outer_const}')
	println(outer_const.str())
}
