using { sap.capire.bookshop as my } from '../db/schema';

type PersonList {
  data : array of {
    id   : Integer;
    name : String;
  };
}

service PersonService @(path:'/person-service') {
  @readonly entity Persons as projection on my.Person;
 
  action importData(payload: PersonList);
  function getNameById(id: Integer) returns String;
}
