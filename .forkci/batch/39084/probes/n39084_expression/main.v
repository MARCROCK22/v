import shape

const own = 5
const minus = -3
const yes = true
const word = 'x'
const half = 1.50

const from_const = $match own {
	shape.size { 'const size' }
	$else { 'const else' }
}

struct Box {
	count int = $match own {
		shape.size { 1 }
		$else { 2 }
	}
}

fn main() {
	value := $match own {
		shape.limit { 'limit' }
		shape.size { 'size' }
		$else { 'else' }
	}
	println(value)
	println(from_const)
	println(Box{}.count)
}
