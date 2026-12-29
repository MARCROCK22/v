struct App { a int b string }
fn main() { app := App{ a: 1 b: 'x' } $for f in App.fields { println(app.$(f.name)) } }
