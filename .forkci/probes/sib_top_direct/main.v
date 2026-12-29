struct App { a int }
fn show[T](v T) { println(v) }
$for f in App.fields { show(f.name) }
