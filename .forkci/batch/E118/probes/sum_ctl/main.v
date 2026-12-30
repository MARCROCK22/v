type Value = int | string

fn add_mut(mut v Value) {
	v = 'text'
}

fn main() {
	inc := add_mut
	mut v := Value(1)
	inc(mut v)
	println(v)
}
