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

fn use1[T](x T) int {
	value := Box1{}
	return value.call(1)
}

fn use2[T](x T) int {
	value := Box2{}
	return value.call(1)
}

fn use3[T](x T) int {
	value := Box3{}
	return value.call(1)
}

fn use4[T](x T) int {
	value := Box4{}
	return value.call(1)
}

fn use5[T](x T) int {
	value := Box5{}
	return value.call(1)
}

fn use6[T](x T) int {
	value := Box6{}
	return value.call(1)
}

fn use7[T](x T) int {
	value := Box7{}
	return value.call(1)
}

fn use8[T](x T) int {
	value := Box8{}
	return value.call(1)
}

fn main() {
	println(use1(1))
	println(use2(1))
	println(use3(1))
	println(use4(1))
	println(use5(1))
	println(use6(1))
	println(use7(1))
	println(use8(1))
	println(use1('a'))
	println(use2('a'))
	println(use3('a'))
	println(use4('a'))
	println(use5('a'))
	println(use6('a'))
	println(use7('a'))
	println(use8('a'))
}
