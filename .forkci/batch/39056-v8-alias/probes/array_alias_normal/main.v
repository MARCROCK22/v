type Ids = []int

fn (r Ids) tagged[T](x T) string {
	return 'ids ${x} ${T.name}'
}

fn main() {
	u := Ids([3])
	f := u.tagged[int]
	println(f(5))
}
