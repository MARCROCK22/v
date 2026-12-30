import a.deep

fn main() {
	$for x in deep.limits.fields {
		println(x.name)
	}
	println('end')
}
