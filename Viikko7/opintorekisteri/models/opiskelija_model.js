const db = require('../database');

const opiskelija = {
  getAll: function(callback) {
    return db.query('select * from opiskelija', callback);
  },
  getOne: function(id, callback) {
    return db.query('select * from opiskelija where idOpiskelija=?', [id], callback);
  },
  add: function(o, callback) {
    return db.query(
      'insert into opiskelija (Etunimi,Sukunimi,Osoite,Luokkatunnus) values(?,?,?,?)',
      [o.Etunimi, o.Sukunimi, o.Osoite, o.Luokkatunnus],
      callback
    );
  },
  delete: function(id, callback) {
    return db.query('delete from opiskelija where idOpiskelija=?', [id], callback);
  },
  update: function(id, o, callback) {
    return db.query(
      'update opiskelija set Etunimi=?,Sukunimi=?,Osoite=?,Luokkatunnus=? where idOpiskelija=?',
      [o.Etunimi, o.Sukunimi, o.Osoite, o.Luokkatunnus, id],
      callback
    );
  }
};
module.exports = opiskelija;