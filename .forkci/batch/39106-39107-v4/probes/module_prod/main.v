import geo

const found = geo.Point{2, 0} in geo.list
const text = if geo.found { geo.name + '!' } else { '' }

fn main() {
	println(geo.found)
	println(geo.name)
	println(geo.size)
	println(found)
	println(text)
}
