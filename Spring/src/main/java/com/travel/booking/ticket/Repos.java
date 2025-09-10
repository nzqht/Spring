package com.travel.booking.ticket;

import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface AttractionRepository extends JpaRepository<Attraction, Long> {}
public interface TicketTypeRepository extends JpaRepository<TicketType, Long> {
    List<TicketType> findByAttractionId(Long attractionId);
}
public interface TicketBookingRepository extends JpaRepository<TicketBooking, Long> {
    Optional<TicketBooking> findByOrderNo(String orderNo);
}
