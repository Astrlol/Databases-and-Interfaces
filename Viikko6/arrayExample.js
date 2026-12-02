const bookArray=[
{'id_book': 1, 'name': "C++", 'author': "Jim Smith", 'isbn': "978-1234567890"},
{'id_book': 2, 'name': "Java", 'author': "Lisa Jones", 'isbn': "978-2345678901"},
{'id_book': 3, 'name': "MySQL", 'author': "Bob Daniels", 'isbn': "978-3456789012"}
];

console.log(typeof bookArray);
console.log(bookArray);
console.log(bookArray[0]);
console.log(bookArray[0].name);
console.log(bookArray.length);

for (let i = 0; i < bookArray.length; i++) {
    console.log(bookArray[i].name)
};