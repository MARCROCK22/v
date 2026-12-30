struct Box1 {
	call fn (int) int = fn (n int) int {
		g := fn (k int) int {
			return k + 100
		}
		return g(n)
	}
}

struct Box2 {
	call fn (int) int = fn (n int) int {
		g := fn (k int) int {
			return k + 200
		}
		return g(n)
	}
}

struct Box3 {
	call fn (int) int = fn (n int) int {
		g := fn (k int) int {
			return k + 300
		}
		return g(n)
	}
}

struct Box4 {
	call fn (int) int = fn (n int) int {
		g := fn (k int) int {
			return k + 400
		}
		return g(n)
	}
}

struct Box5 {
	call fn (int) int = fn (n int) int {
		g := fn (k int) int {
			return k + 500
		}
		return g(n)
	}
}

struct Box6 {
	call fn (int) int = fn (n int) int {
		g := fn (k int) int {
			return k + 600
		}
		return g(n)
	}
}

struct Box7 {
	call fn (int) int = fn (n int) int {
		g := fn (k int) int {
			return k + 700
		}
		return g(n)
	}
}

struct Box8 {
	call fn (int) int = fn (n int) int {
		g := fn (k int) int {
			return k + 800
		}
		return g(n)
	}
}

fn use1() int {
	value := Box1{}
	return value.call(1)
}

fn use2() int {
	value := Box2{}
	return value.call(1)
}

fn use3() int {
	value := Box3{}
	return value.call(1)
}

fn use4() int {
	value := Box4{}
	return value.call(1)
}

fn use5() int {
	value := Box5{}
	return value.call(1)
}

fn use6() int {
	value := Box6{}
	return value.call(1)
}

fn use7() int {
	value := Box7{}
	return value.call(1)
}

fn use8() int {
	value := Box8{}
	return value.call(1)
}

fn main() {
	println(use1())
	println(use2())
	println(use3())
	println(use4())
	println(use5())
	println(use6())
	println(use7())
	println(use8())
}
