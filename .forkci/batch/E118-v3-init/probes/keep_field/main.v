struct Conf {
	run fn (mut []int) @[required]
}

const conf = Conf{
	run: add_mut
}
const act = conf.run

fn add_mut(mut n []int) {
	n << 1000
}

fn main() {
	mut a := [1]
	act(mut a)
	println(a)
}
