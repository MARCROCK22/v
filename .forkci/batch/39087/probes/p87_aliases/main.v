type Ints = []int
type Texts = []int

fn (t Texts) str() string {
	return 'own ${t.len}'
}

fn (mut a Ints) text() string {
	return a.str()
}

fn show(mut a Ints) {
	println(a.str() == '${a}')
	println(a.str().contains('&'))
}

fn own(mut a Texts) {
	println(a.str())
}

fn main() {
	mut a := Ints([1, 2])
	show(mut a)
	println(a.text().contains('&'))
	mut t := Texts([1, 2])
	own(mut t)
}
