import lib

fn main() {
	$for f in lib.Point.fields {
		println(f.name)
	}
	$for p in lib.run.params {
		println(p.name)
	}
}
