type Id = int

fn one[U](_ U) string {
	return U.name
}

fn top[A](_ A) string {
	return one(Id(4)) + ' ' + one(4)
}

fn main() {
	println(one(Id(4)) + ' ' + one(4))
	println(top('s'))
}
