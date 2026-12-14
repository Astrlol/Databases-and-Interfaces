const express = require('express');
const router = express.Router();
const model = require('../models/opintojakso_model');

router.get('/', function (request, response) {
  model.getAll(function (err, dbResult) {
    if (err) {
      response.status(500).json(err);
    } else {
      response.json(dbResult);
    }
  });
});

router.get('/:id', function (request, response) {
  model.getOne(request.params.id, function (err, dbResult) {
    if (err) {
      response.status(500).json(err);
    } else {
      response.json(dbResult);
    }
  });
});

router.post('/', function (request, response) {
  model.add(request.body, function (err, dbResult) {
    if (err) {
      response.status(500).json(err);
    } else {
      response.status(201).json(dbResult);
    }
  });
});

router.put('/:id', function (request, response) {
  model.update(request.params.id, request.body, function (err, dbResult) {
    if (err) {
      response.status(500).json(err);
    } else {
      response.json(dbResult);
    }
  });
});

router.delete('/:id', function (request, response) {
  model.delete(request.params.id, function (err, dbResult) {
    if (err) {
      response.status(500).json(err);
    } else {
      response.json(dbResult);
    }
  });
});

module.exports = router;