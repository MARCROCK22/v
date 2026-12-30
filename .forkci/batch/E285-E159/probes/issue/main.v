type Meters = f64

fn (a Meters) == (b Meters) bool {
	return int(a) == int(b)
}

fn (a Meters) + (b Meters) Meters {
	return Meters(f64(a) + f64(b) + 100)
}

fn show[T](a T, b T) {
	println(a == b)
	println(b in [a])
	println(f64(a + b))
	mut sum := a
	sum += b
	println(f64(sum))
}

fn main() {
	a := Meters(1.25)
	b := Meters(1.75)
	println(a == b)
	println(b in [a])
	println(f64(a + b))
	mut sum := a
	sum += b
	println(f64(sum))
	show(a, b)
}
