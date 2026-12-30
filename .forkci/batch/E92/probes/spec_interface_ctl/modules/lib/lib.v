module lib

pub fn used() int {
	return 1
}

spec interface Stepper {
	step(x u32) u32 {
		ensures result == x + 1
	}
}

struct Counter implements Stepper {}

fn (c Counter) step(x u32) u32 {
	return x + 1
}

fn three() int {
	c := Counter{}
	return int(c.step(2))
}

pub fn unused() int {
	return three()
}
