module m

pub struct Box1 {
pub:
	call fn (int) int = fn (n int) int {
		return n + 100
	}
}

pub struct Box2 {
pub:
	call fn (int) int = fn (n int) int {
		return n + 200
	}
}

pub struct Box3 {
pub:
	call fn (int) int = fn (n int) int {
		return n + 300
	}
}

pub struct Box4 {
pub:
	call fn (int) int = fn (n int) int {
		return n + 400
	}
}

pub struct Box5 {
pub:
	call fn (int) int = fn (n int) int {
		return n + 500
	}
}

pub struct Box6 {
pub:
	call fn (int) int = fn (n int) int {
		return n + 600
	}
}

pub struct Box7 {
pub:
	call fn (int) int = fn (n int) int {
		return n + 700
	}
}

pub struct Box8 {
pub:
	call fn (int) int = fn (n int) int {
		return n + 800
	}
}

pub fn use1() int {
	value := Box1{}
	return value.call(1)
}

pub fn use2() int {
	value := Box2{}
	return value.call(1)
}

pub fn use3() int {
	value := Box3{}
	return value.call(1)
}

pub fn use4() int {
	value := Box4{}
	return value.call(1)
}

pub fn use5() int {
	value := Box5{}
	return value.call(1)
}

pub fn use6() int {
	value := Box6{}
	return value.call(1)
}

pub fn use7() int {
	value := Box7{}
	return value.call(1)
}

pub fn use8() int {
	value := Box8{}
	return value.call(1)
}
