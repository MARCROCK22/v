struct Host {
	n int
}

fn (h Host) names[U](u U) string {
	return 'host ${h.n} ${u}'
}

fn (shapes Host) run() {
	f := shapes.names[string]
	println(f('s'))
}

fn main() {
	h := Host{5}
	h.run()
	println(other())
}
