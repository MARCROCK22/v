struct Limits {
mut:
	size  int
	sides []int
}

const limits = Limits{
	size: 1
}

fn grow(limits &Limits) {
	unsafe {
		limits.sides << 3
		limits.sides[0]++
	}
}

fn main() {
	own := Limits{
		sides: [1]
	}
	grow(&own)
	println(own.sides)
	println(limits.sides)
}
