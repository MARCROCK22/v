struct Box1 {
	call fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n + 100
		}
		return f()
	}
}

struct Box2 {
	call fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n + 200
		}
		return f()
	}
}

struct Box3 {
	call fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n + 300
		}
		return f()
	}
}

struct Box4 {
	call fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n + 400
		}
		return f()
	}
}

struct Box5 {
	call fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n + 500
		}
		return f()
	}
}

struct Box6 {
	call fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n + 600
		}
		return f()
	}
}

struct Box7 {
	call fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n + 700
		}
		return f()
	}
}

struct Box8 {
	call fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n + 800
		}
		return f()
	}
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
