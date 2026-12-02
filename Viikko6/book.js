const book = {
    bookArray: [
    {'name' :"C++", 'author' :"Jim Smith"},
    {'name' :"Java", 'author' :"Lisa Jones"},
    {'name' :"MySQL", 'author' :"Bob Daniels"}
],

      getAll(callback) {
    return db.query('select * from book', callback);
      }

};