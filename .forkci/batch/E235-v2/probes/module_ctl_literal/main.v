import shop

fn main() {
	h := shop.Handler{}
	println(h.run(shop.Options{ size: 5 }))
}
