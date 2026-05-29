package com.faurrage.service;

import com.faurrage.model.Demande;
import com.faurrage.model.DemandeStatus;
import com.faurrage.model.Status;
import com.faurrage.repository.DemandeRepository;
import com.faurrage.repository.DemandeStatusRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.DayOfWeek;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.List;

@Service
public class DemandeStatusService {
    @Autowired
    private DemandeStatusRepository repository;
    @Autowired
    private DemandeRepository demandeRepository;

    public void save(DemandeStatus ds){
        repository.save(ds);
    }

    public DemandeStatus getByDemandeAndStatus(Demande demande, Status status){
        return repository.findByDemandeAndStatus(demande, status);
    }

    public List<Status> findAllSatusByReference(String reference){

        Demande demande =
                demandeRepository.findByReference(reference);

        List<Status> statuses = new ArrayList<>();

        if(demande == null){
            return statuses;
        }

        List<DemandeStatus> demandeStatuses =
                repository.findByDemande(demande);

        for(DemandeStatus ds : demandeStatuses){

            statuses.add(ds.getStatus());
        }

        return statuses;
    }

    public List<DemandeStatus> getByDemande(Demande demande){
        return repository.findByDemande(demande);
    }

    public long calculateWorkingMinutes(
            LocalDateTime start,
            LocalDateTime end
    ) {

        LocalTime START_WORK = LocalTime.of(8, 0);
        LocalTime END_WORK = LocalTime.of(16, 0);

        if (start.isAfter(end)) {
            return 0;
        }

        long totalMinutes = 0;

        LocalDate currentDate = start.toLocalDate();
        LocalDate endDate = end.toLocalDate();

        while (!currentDate.isAfter(endDate)) {

            DayOfWeek day = currentDate.getDayOfWeek();

            // Ignore samedi et dimanche
            if (day != DayOfWeek.SATURDAY &&
                    day != DayOfWeek.SUNDAY) {

                LocalDateTime dayWorkStart =
                        LocalDateTime.of(currentDate, START_WORK);

                LocalDateTime dayWorkEnd =
                        LocalDateTime.of(currentDate, END_WORK);

                // Détermine le vrai début pour ce jour
                LocalDateTime effectiveStart =
                        currentDate.equals(start.toLocalDate())
                                ? (start.isAfter(dayWorkStart) ? start : dayWorkStart)
                                : dayWorkStart;

                // Détermine la vraie fin pour ce jour
                LocalDateTime effectiveEnd =
                        currentDate.equals(end.toLocalDate())
                                ? (end.isBefore(dayWorkEnd) ? end : dayWorkEnd)
                                : dayWorkEnd;

                if (effectiveStart.isBefore(effectiveEnd)) {

                    totalMinutes +=
                            ChronoUnit.MINUTES.between(
                                    effectiveStart,
                                    effectiveEnd
                            );
                }
            }

            currentDate = currentDate.plusDays(1);
        }

        return totalMinutes;
    }
}
