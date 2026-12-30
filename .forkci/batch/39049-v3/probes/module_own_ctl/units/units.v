module units

pub type Degree = f64

pub fn (a Degree) == (b Degree) bool {
	return int(a) == int(b)
}

pub fn (a Degree) < (b Degree) bool {
	return int(a) > int(b)
}

pub fn (a Degree) + (b Degree) Degree {
	return Degree(f64(a) + f64(b) + 100)
}

pub fn same[T](a T, b T) bool {
	return a == b
}

pub fn differ[T](a T, b T) bool {
	return a != b
}

pub fn less[T](a T, b T) string {
	return '${a < b} ${a > b} ${a <= b} ${a >= b}'
}

pub fn has[T](list []T, x T) string {
	return '${x in list} ${list.contains(x)} ${list.index(x)} ${x !in list}'
}

pub fn sorted[T](list []T) []T {
	mut l := list.clone()
	l.sort(a < b)
	return l
}

pub fn total[T](list []T) T {
	mut sum := list[0]
	for x in list[1..] {
		sum += x
	}
	return sum
}

pub fn add[T](a T, b T) T {
	return a + b
}

pub fn add_at[T](list []T, x T) T {
	mut l := list.clone()
	l[0] += x
	mut m := {
		'k': list[1]
	}
	m['k'] += x
	return if m['k'] > l[0] { m['k'] } else { l[0] }
}

struct Holder {
mut:
	d    Degree
	list []Degree
}

fn close(a Degree, b Degree) bool {
	return a == b
}

pub fn run() string {
	mut h := Holder{
		d:    1.25
		list: [Degree(1.25), 2.5]
	}
	ok := [close(1.25, 1.75), Degree(1.25) == Degree(1.75), h.d == Degree(1.5), h.list[1] == Degree(2.75),
		Degree(2.75) in h.list, h.list == [Degree(1.5), 2.75]]
	h.d += Degree(1)
	h.list[0] += Degree(1)
	mut sum := Degree(1)
	sum += Degree(2)
	return '${ok} ${f64(h.d)} ${f64(h.list[0])} ${f64(sum)} ${Degree(1) < Degree(2)}'
}

pub fn mixed[T](x T) string {
	a := Degree(1.25)
	b := Degree(1.75)
	list := [a]
	mut sum := Degree(1)
	sum += Degree(2)
	return '${a == b} ${x == x} ${b in list} ${list[0] == b} ${f64(sum)}'
}
