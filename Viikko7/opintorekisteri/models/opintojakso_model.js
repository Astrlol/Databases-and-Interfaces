const db = require('../database');

const opintojakso = {
  getAll: function(callback) {
    return db.query('select * from opintojakso', callback);
  },
  getOne: function(id, callback) {
    return db.query('select * from opintojakso where idOpintojakso=?', [id], callback);
  },
  add: function(o, callback) {
    return db.query(
      'insert into opintojakso (Koodi,Laajuus,Nimi) values(?,?,?)',
      [o.Koodi, o.Laajuus, o.Nimi],
      callback
    );
  },
  delete: function(id, callback) {
    return db.query('delete from opintojakso where idOpintojakso=?', [id], callback);
  },
  update: function(id, o, callback) {
    return db.query(
      'update opintojakso set Koodi=?,Laajuus=?,Nimi=? where idOpintojakso=?',
      [o.Koodi, o.Laajuus, o.Nimi, id],
      callback
    );
  }
};
module.exports = opintojakso;