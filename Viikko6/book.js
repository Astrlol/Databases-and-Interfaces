const book = {
    bookArray: [
{'id_book': 1, 'name': "C++", 'author': "Jim Smith", 'isbn': "978-1234567890"},
{'id_book': 2, 'name': "Java", 'author': "Lisa Jones", 'isbn': "978-2345678901"},
{'id_book': 3, 'name': "MySQL", 'author': "Bob Daniels", 'isbn': "978-3456789012"}
],

    getAllBooks: function(){
        console.log(this.bookArray);
    },
    getOneBook: function(x){
        console.log(this.bookArray[x]);
    },
    addBook: function(id_book, name, author, isbn){
        this.bookArray.push({id_book, name, author, isbn})
    }


};

book.getAllBooks();
book.getOneBook(1);
book.addBook(4, "Python", "Ann Lee", "978-4567890123");
book.getAllBooks();