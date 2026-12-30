import other

type Any2 = bool | f64

fn (a Any2) str() string {
	return 'main any'
}

fn main() {
	println(other.holder())
	println(Any2(true))
}
