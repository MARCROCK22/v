import holders


fn main() {
	println(holders.Holder{}.shape.name())
	println(holders.Holder{n: 1}.item.shape.name())
	println(holders.Aliased{}.shape.name())
}
