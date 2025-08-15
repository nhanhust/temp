const express = require('express');
// Thêm module express vào project. Trong Node, khi muốn sử dụng một module, bạn sẽ phải dùng hàm require() với tham số là tên module
const app = express(); 
// Khởi tạo một app mới sử dụng module express
const port = 3000; 
// Định nghĩa tên cổng để chạy ứng dụng NodeJS của bạn trên server, ở đây là cổng 8080, bạn cũng có thể chọn cổng 3000



app.set('views', './views'); // Thư mục views nằm cùng cấp với file app.js
app.set('view engine', 'pug'); // Sử dụng pug làm view engine

app.use(express.json()) // for parsing application/json
app.use(express.urlencoded({ extended: true })) // for parsing application/x-www-form-urlencoded

app.get('/', function(req, res){
	res.send("<h2>This is my first app</h2>");
})

// Require user route
const userRoute = require('./routes/user')
// Dùng userRoute cho tất cả các route bắt đầu bằng '/users'
app.use('/users', userRoute);

app.listen(port, function(){
    console.log("Your app running on port " + port);
})
// Hàm listen() sẽ khởi động server. Hàm này có 2 tham số,
//  tham số đầu tiên là port mà ứng dụng NodeJS của bạn sẽ chạy, 
// tham số thứ 2 là một callback function sẽ được gọi khi server khởi động