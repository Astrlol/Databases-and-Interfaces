const readline = require('readline');

const rl = readline.createInterface({
    input: process.stdin,
    output: process.stdout
});



rl.question('Give me a number: ', (ans) =>
rl.question('Give me another number: ', (ans2) =>    {
    const a = Number(ans);
    const b = Number(ans2);

    if (isNaN(a) || isNaN(b)) {
        console.log("At least one of the inputs is not a number!");
    } else if ( a > b) {
        console.log(`${a} is the bigger number.`);
    }   else if ( a < b){
        console.log(`${b} is the bigger number.`);
    } else {
        console.log("Numbers are equal");
    }

    rl.close();
}));

