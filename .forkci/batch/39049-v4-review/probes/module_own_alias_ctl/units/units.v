module units

pub type Degree = f64

pub fn (a Degree) + (b Degree) Degree {
	return Degree(f64(a) + f64(b) + 100)
}

pub fn (a Degree) == (b Degree) bool {
	return int(a) == int(b)
}

pub fn (a Degree) < (b Degree) bool {
	return int(a) > int(b)
}

fn bump(mut a Degree) {
	a += Degree(2)
}

pub fn plain() f64 {
	mut a := Degree(1)
	bump(mut a)
	return f64(a)
}

pub fn generic[T](x T, y T) string {
	mut a := Degree(1)
	bump(mut a)
	a += Degree(2)
	b := Degree(1.25)
	c := Degree(1.75)
	return '${f64(a)} ${b == c} ${b != c} ${b < Degree(2)} ${x == y}'
}
