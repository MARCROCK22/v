struct Limits {
mut:
	size int
}

const limits = Limits{
	size: 1
}

struct Pair {
	a int
	b int
}

fn total[T](value T) int {
	mut sum := 0
	$for field in T.fields {
		$if field.typ is int {
			mut limits := value.$(field.name)
			limits += 1
			sum += limits
		}
	}
	return sum
}

fn main() {
	println(total(Pair{ a: 1, b: 2 }))
	println(limits.size)
}
