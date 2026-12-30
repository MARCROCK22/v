const inc = add_mut

fn add_mut(mut n []int) {
	n << 1000
}

struct Conf {
	run fn (mut []int) @[required]
}

const conf = Conf{
	run: add_mut
}

fn main() {
	mut a := [1]
	conf.run(mut a)
	println(a)
}
