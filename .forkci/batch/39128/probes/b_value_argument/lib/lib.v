module lib

pub enum Mode {
	off
	on = 4
}

pub fn Mode.num() int {
	return 4
}

fn apply(g fn () int) int {
	return g()
}

pub fn f() int {
	return apply(Mode.num)
}
