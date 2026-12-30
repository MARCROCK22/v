type Num = int

struct Shape {}

$if Num is string {
	fn (s Shape) str() string {
		return 'wrong'
	}
}

fn main() {
	println(Shape{})
}
