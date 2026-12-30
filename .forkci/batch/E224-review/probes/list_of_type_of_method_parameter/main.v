struct Calc {}

fn (c Calc) add(a int, b string) int {
	return a + b.len
}

fn show[T]() {
	$for method in T.methods {
		$for param in method.params {
			value := $zero([]param.typ)
			println('${param.name} ${typeof(value).name}')
		}
	}
}

fn main() {
	println(Calc{}.add(1, 'a'))
	show[Calc]()
}
