import one
import two



fn f[T](_ T) {
	$for field in one.state.fields {
		println(field.name)
	}
	$for field in two.state.fields {
		println(field.name)
	}
	println('end')
}

fn main() {
	f(1)
	one.show(1)
	two.show(1)
}
