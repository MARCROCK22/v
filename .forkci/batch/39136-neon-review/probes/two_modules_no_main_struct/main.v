import moda
import modb

fn main() {
	println(moda.Id(1))
	modb.show()
	println(modb.Item{ id: modb.Id(8) })
}
