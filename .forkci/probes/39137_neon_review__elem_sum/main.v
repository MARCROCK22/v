type Val = int | string

fn make_vals() [2]Val {
	return [Val(3), Val('ok')]!
}

const vals = make_vals()

fn main() {
	println('${vals}')
	println(vals.str())
}
