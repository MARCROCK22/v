import one
import two

fn main() {
	a := map[string]one.Item{}
	b := map[string]two.Item{}
	println(a['a'].text)
	println(b['a'].text)
}
