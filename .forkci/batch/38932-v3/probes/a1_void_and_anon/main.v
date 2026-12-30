fn call[T](f fn () T) T {
	return f()
}

fn each[T](xs []T, f fn (T)) {
	for x in xs {
		f(x)
	}
}

fn id[T](x T) T {
	return x
}

union Raw {
	a u32
	b f32
}

fn main() {
	println(call(fn () int {
		return 4
	}))
	each([1, 2], fn (n int) {
		println(n)
	})
	println(id(struct {
		n: 7
	}).n)
	println(unsafe { id(Raw{ a: 5 }).a })
}
