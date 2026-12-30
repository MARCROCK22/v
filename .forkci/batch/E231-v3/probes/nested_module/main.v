import shop

struct Deep {
	item shop.Item
}

struct First {
	deep Deep
}

struct Second {
	deep Deep
}

type Either = First | Second

fn read(e Either) string {
	return e.deep.item.text
}

fn main() {
	deep := Deep{
		item: shop.Item{
			text: 'given'
		}
	}
	println(read(First{
		deep: deep
	}))
	println(read(Second{
		deep: deep
	}))
}
