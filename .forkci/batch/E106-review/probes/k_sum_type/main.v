type Value = int | string

const values = [Value(1), Value('a')]

const x = [values.map(if it is int { 'int' } else { 'string' })]

fn main() {
	println(x)
}
