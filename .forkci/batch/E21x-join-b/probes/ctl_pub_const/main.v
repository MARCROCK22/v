const base = 7

pub const size = base
	+ 3
	- 1

@[markused]
pub const other = base
	- 5

fn main() {
	println(size)
	println(other)
}
