struct Limits {
mut:
	size  int
	sides []int
}

const limits = Limits{
	size: 1
}

fn show(item &Limits) {
	$for field in Limits.fields {
		$if field.typ is int {
			limits := unsafe { item }
			println('${field.name} ${limits.size}')
		} $else {
			println('${field.name} ${limits.size}')
		}
	}
	println(limits.size + 10)
}

fn main() {
	own := Limits{
		size: 5
	}
	show(&own)
}
