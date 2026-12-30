module lib

pub enum Mode {
	off
	on = 4
}

pub fn Mode.num() int {
	return 4
}

pub fn f[T]() int {
	value := T.num()
	mut sum := value
	sum += T.num()
	return sum
}
