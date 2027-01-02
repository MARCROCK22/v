type Inner = [2]int
type Outer = Inner

fn make_outer() Outer {
	return Outer(Inner([4, 5]!))
}

const outer_const = make_outer()

fn main() {
	outer_var := make_outer()
	println('${outer_const}' == '${outer_var}')
	println(outer_const.str() == outer_var.str())
	println('${outer_const}')
	println(outer_const.len)
}
