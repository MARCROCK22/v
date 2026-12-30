struct Deep {}

fn (d Deep) describe() string {
	return 'deep'
}

fn (d Deep) below() string {
	return 'below'
}

struct Plain {
	Deep
}

fn (p Plain) describe() string {
	return 'plain'
}

struct Outer {
	Plain
}

fn main() {
	println(Outer{}.describe())
	println(Outer{}.below())
}
