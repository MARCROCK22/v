import lib as l

fn main() {
	$for x in l.limits.fields {
		println(x.name)
	}
	println('end')
}
