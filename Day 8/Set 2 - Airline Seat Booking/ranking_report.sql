USE AirlineBookingDB;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Bookings WHERE FlightId=1 AND SeatNo='12B')
BEGIN
    UPDATE dbo.Seats SET SeatStatus='BOOKED' WHERE FlightId=1 AND SeatNo='12B';
    INSERT INTO dbo.Bookings (FlightId,SeatNo,PassengerId,Fare)
    VALUES (1,'12B',202,4500.00);
END;
IF NOT EXISTS (SELECT 1 FROM dbo.Bookings WHERE FlightId=1 AND SeatNo='12C')
BEGIN
    UPDATE dbo.Seats SET SeatStatus='BOOKED' WHERE FlightId=1 AND SeatNo='12C';
    INSERT INTO dbo.Bookings (FlightId,SeatNo,PassengerId,Fare)
    VALUES (1,'12C',203,5200.00);
END;

SELECT B.FlightId, P.PassengerName, B.Fare,
       RANK() OVER (PARTITION BY B.FlightId ORDER BY B.Fare DESC) AS FareRank,
       DENSE_RANK() OVER (PARTITION BY B.FlightId ORDER BY B.Fare DESC) AS DenseFareRank
FROM dbo.Bookings AS B
JOIN dbo.Passengers AS P ON P.PassengerId = B.PassengerId
ORDER BY B.FlightId, FareRank, P.PassengerName;
GO

;WITH RankedPassengers AS
(
    SELECT B.FlightId, B.BookingId, P.PassengerName, B.Fare,
           RANK() OVER (PARTITION BY B.FlightId ORDER BY B.Fare DESC) AS FareRank,
           DENSE_RANK() OVER (PARTITION BY B.FlightId ORDER BY B.Fare DESC) AS DenseFareRank,
           SUM(B.Fare) OVER
             (PARTITION BY B.FlightId
              ORDER BY B.BookingDate, B.BookingId
              ROWS UNBOUNDED PRECEDING) AS RunningRevenue
    FROM dbo.Bookings AS B
    JOIN dbo.Passengers AS P ON P.PassengerId = B.PassengerId
)
SELECT FlightId, BookingId, PassengerName, Fare,
       FareRank, DenseFareRank, RunningRevenue
FROM RankedPassengers
ORDER BY FlightId, BookingId;
GO
