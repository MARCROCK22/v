module config

pub const size = 1
pub const sides = [1, 2]

pub struct Config {
pub mut:
	size  int
	sides []int
}

pub struct Holder[T] {
pub mut:
	size T
}

pub fn (mut config Config) set() {
	config.size = 3
	config.sides << 3
	defer {
		config.size++
	}
	f := fn [mut config] () {
		config.size = 9
		config.sides << 9
	}
	f()
}

pub fn (mut config Holder[T]) put(x T) {
	config.size = x
}

pub fn change(mut config Config) {
	config.size += 10
	fill(mut config.sides)
}

fn fill(mut sides []int) {
	sides << 4
}

pub fn all(mut list []Config) int {
	for mut config in list {
		config.size = 5
		config.sides << 5
	}
	mut sum := 0
	for i, mut config in list {
		config.size += i
		sum += config.size + config.sides.len
	}
	return sum
}

pub fn local() int {
	mut config := Config{}
	config.size = 7
	config.sides << 7
	if config.size > 0 {
		config.size++
	}
	return config.size + config.sides.len
}
