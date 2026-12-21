use("HospitalRecordsDB");

db.createCollection("clinical_notes", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["patientId", "diagnosis", "noteType", "noteDate"],
      properties: {
        patientId: { bsonType: "int" },
        diagnosis: { bsonType: "string" },
        noteType: { bsonType: "string" },
        noteDate: { bsonType: "date" }
      }
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});

db.clinical_notes.insertMany([
  {
    patientId: NumberInt(1),
    diagnosis: "High Blood Pressure",
    noteType: "General",
    noteDate: new Date(),
    notes: "Patient advised to monitor blood pressure.",
    doctor: "Dr. Kumar"
  },
  {
    patientId: NumberInt(2),
    diagnosis: "Migraine",
    noteType: "Detailed",
    noteDate: new Date(),
    symptoms: ["Headache", "Nausea"],
    treatment: {
      medicine: "Pain Relief",
      advice: "Take proper rest"
    }
  }
]);


db.clinical_notes.find({ diagnosis: "Migraine" });
