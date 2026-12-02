const readline = require('readline');

const rl = readline.createInterface({
    input: process.stdin,
    output: process.stdout
});


rl.question('Give me a word: ', (word) => {
    const lower = word.toLowerCase();
    const reversed = lower.split('').reverse().join('');

    if (lower === reversed) {
        console.log(`${word} is a palindrome.`);
    } else {
        console.log(`${word} is not a palindrome.`);
    }

    rl.close();
});