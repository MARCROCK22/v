import holders

type Shape = int | string

fn main() {
	println(holders.Holder{}.shape.name())
}
