import boxes

struct Local {
	size  int
	name  string
	words []string
}

fn make[T](zz T) string {
	b := boxes.Box[T]{
		v: zz
	}
	return '${b.v} ${b.n} ${b.w.len}'
}

fn main() {
	println(make(5))
	println(make('t'))
}
