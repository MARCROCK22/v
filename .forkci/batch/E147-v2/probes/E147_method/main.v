struct Shape {
	size int
}

const level = u8(5)

$if level == 4 {
	fn (s Shape) str() string {
		return 'wrong'
	}
}

fn main() {
	println(Shape{
		size: 1
	})
}
