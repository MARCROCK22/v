import lib

fn main() {
	$for x in lib.limits.inner.fields {
		println(x.name)
	}
	println('end')
}
