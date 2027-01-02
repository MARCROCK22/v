fn make_opts() [2]?int {
	return [?int(10), ?int(none)]!
}

const opts = make_opts()

fn main() {
	println('${opts}')
	println(opts.str())
}
