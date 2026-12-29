struct Pt { a int b int }
struct Hold { cb fn () []string = fn () []string { mut r := []string{} $for f in Pt.fields { r << f.name } return r } }
fn main() { println(Hold{}.cb()) }
