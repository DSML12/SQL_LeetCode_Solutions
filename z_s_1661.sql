# find the process time for each machine, process pair
With process_time As(
    Select  machine_id,
            process_id,
            max(timestamp) - min(timestamp) As 'proc_time'
    From Activity
    Group by machine_id, process_id 
)

# group by machine_id and compute avg_process_time
Select  machine_id,
        Round(sum(proc_time) / count(*), 3) As 'processing_time'
From process_time
Group by machine_id
