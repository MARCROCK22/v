struct Box1 {
	call fn (int) int = fn (n int) int {
		return n + 100
	}
}

struct Box2 {
	call fn (int) int = fn (n int) int {
		return n + 200
	}
}

struct Box3 {
	call fn (int) int = fn (n int) int {
		return n + 300
	}
}

struct Box4 {
	call fn (int) int = fn (n int) int {
		return n + 400
	}
}

struct Box5 {
	call fn (int) int = fn (n int) int {
		return n + 500
	}
}

struct Box6 {
	call fn (int) int = fn (n int) int {
		return n + 600
	}
}

struct Box7 {
	call fn (int) int = fn (n int) int {
		return n + 700
	}
}

struct Box8 {
	call fn (int) int = fn (n int) int {
		return n + 800
	}
}

fn use1() int {
	f := fn (n int) int {
		return n * 1
	}
	value := Box1{}
	return f(value.call(1))
}

fn use2() int {
	value := Box2{}
	return value.call(1)
}

fn use3() int {
	f := fn (n int) int {
		return n * 3
	}
	value := Box3{}
	return f(value.call(1))
}

fn use4() int {
	value := Box4{}
	return value.call(1)
}

fn use5() int {
	f := fn (n int) int {
		return n * 5
	}
	value := Box5{}
	return f(value.call(1))
}

fn use6() int {
	value := Box6{}
	return value.call(1)
}

fn use7() int {
	f := fn (n int) int {
		return n * 7
	}
	value := Box7{}
	return f(value.call(1))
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
