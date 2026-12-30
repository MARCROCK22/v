fn apply[A, B](f fn (A) B, x A) B {
	return f(x)
}

fn each[A, B](xs []A, f fn (A) B) []B {
	mut res := []B{}
	for x in xs {
		res << f(x)
	}
	return res
}

fn fold[A, B](xs []A, start B, f fn (B, A) B) B {
	mut r := start
	for x in xs {
		r = f(r, x)
	}
	return r
}

fn run[T](x T) {
	pair := fn [T](x T) []T {
		return [x, x]
	}
	println(apply(pair, x))
	println(apply[T, []T](pair, x))
	println(each([x], pair))
	xs := [x, x]
	println(xs.map(pair))
	println(xs.map(pair(it)))
	println(xs.map(pair[T](it)))
	yes := fn [T](x T) bool {
		return true
	}
	println(xs.filter(yes))
	println(xs.filter(yes(it)))
	last := x
	cat := fn [last] [T](acc []T, x T) []T {
		mut r := acc.clone()
		r << x
		r << last
		return r
	}
	println(fold([x], []T{}, cat))
	conv := fn [T](x T) string {
		return '<${x}>'
	}
	println(apply(conv, x))
	println(each(xs, conv))
}

fn main() {
	run(1)
	run('s')
}
