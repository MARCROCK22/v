import other

type Any = bool | f64

fn (a Any) str() string {
	return 'main any'
}

fn main() {
	println(other.holder())
	println(Any(true))
}
