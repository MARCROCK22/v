struct Limits {
mut:
	size int
}

const limits = Limits{
	size: 1
}

@[unsafe]
fn grow(limits &Limits) {
	limits.size = 3
}

fn main() {
	mut own := Limits{}
	unsafe {
		grow(&own)
	}
	println(own.size)
	println(limits.size)
}
