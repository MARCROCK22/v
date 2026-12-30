struct V {
	f f64
}

fn (a V) == (b V) bool {
	return '${a.f}' == '${b.f}'
}

fn main() {
	println(V{1.5} in [V{1.5}])
	println(V{1.5} in [V{2.5}])
}
