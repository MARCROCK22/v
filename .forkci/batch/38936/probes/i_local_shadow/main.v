module main


struct Box {
	size int
}

fn main() {
	shape := Box{ size: 6 }
	$if shape.size == 5 {
		println('then')
	} $else {
		println('else')
	}
	println(shape.size)
}
