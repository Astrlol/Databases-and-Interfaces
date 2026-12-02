const express = require('express');
const app = express();
app.use(express.json());

app.use(
    function(req,res,next){
        console.log(`${req.method} ${req.url}`);
        next();
    }
);

app.get('/',
    function(request, response){
        response.send('Hello World!');
    }

);

app.get('/example/:name',
    function(request, response){
        response.send('Hello '+request.params.name);
    }
);

app.get('/example2/:firstName/:lastName',
    function(request, response){
        response.send('Hello '+request.params.firstName+" "+request.params.lastName);
    }
);

app.post('/',
    function(request,response){
        response.send(request.body);
        console.log(request.body);
    }
);

app.listen(3000,
    function() {
        console.log('Server running on port 3000');
    }
);