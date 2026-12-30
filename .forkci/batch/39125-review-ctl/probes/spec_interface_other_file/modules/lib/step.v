module lib

spec interface Stepper {
	step(x u32) u32 {
		ensures
			result == x + 1
	}
}

struct Counter implements Stepper {}

fn (c Counter) step(n u32) u32 {
	return n
}
