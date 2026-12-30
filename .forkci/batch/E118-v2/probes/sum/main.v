const inc = add_mut

type Value = int | string

fn add_mut(mut v Value) {
	v = 'text'
}

fn main() {
	mut v := Value(1)
	inc(mut v)
	println(v)
}
