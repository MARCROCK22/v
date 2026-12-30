module lib

pub fn used() int {
	return keys()
}

fn keys() int {
	mut m := map[string]fn () int{}
	m['a] b'] = fn () int {
		return 4
	}
	return m.len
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
