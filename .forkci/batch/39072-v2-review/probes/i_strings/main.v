type Items = []int
type Texts = []string
type Floats = []f64

fn main() {
	items := Items([1, 2])
	texts := Texts(['a', 'b'])
	floats := Floats([1.25, 2.5])
	println('${items.last():05}|${items.last() + 1}|${items.last()}')
	println('${texts.last():3}|${texts.first() + 'x'}')
	println('${floats.last():.3f}|${floats.first()}')
	println('${items.clone()}|${items.reverse()}|${items.filter(it > 1)}')
}
