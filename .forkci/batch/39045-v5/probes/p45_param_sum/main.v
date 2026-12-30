type Num = int | string

fn on_sum(mut v Num) {
	old, step := v, 1
	v = Num(step)
	println(old is string)
	println(v is int)
}

fn main() {
	mut v := Num('a')
	on_sum(mut v)
}
