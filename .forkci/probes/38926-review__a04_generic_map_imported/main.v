import lib

fn main() {
	$for f in lib.Box[map[string]int].fields {
		println(f.name)
	}
	println('end')
}
