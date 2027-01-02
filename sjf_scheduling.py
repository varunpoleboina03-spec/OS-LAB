from dataclasses import dataclass


@dataclass
class Process:
    process_id: str
    burst_time: int
    waiting_time: int = 0
    turnaround_time: int = 0


def schedule_sjf(processes: list[Process]) -> tuple[list[Process], float, float]:
    """Schedule processes non-preemptively by burst time."""
    pending = list(processes)
    completed: list[Process] = []
    current_time = 0

    while pending:
        shortest = min(pending, key=lambda process: process.burst_time)
        pending.remove(shortest)

        shortest.waiting_time = current_time
        current_time += shortest.burst_time
        shortest.turnaround_time = current_time
        completed.append(shortest)

    average_waiting = sum(process.waiting_time for process in completed) / len(completed)
    average_turnaround = sum(process.turnaround_time for process in completed) / len(completed)
    return completed, average_waiting, average_turnaround


def read_positive_integer(prompt: str) -> int:
    while True:
        try:
            value = int(input(prompt))
            if value <= 0:
                print("Please enter a positive integer.")
                continue
            return value
        except ValueError:
            print("Please enter a valid integer.")


def main() -> None:
    print("Non-Preemptive Shortest Job First (SJF) CPU Scheduling")
    process_count = read_positive_integer("Enter the number of processes: ")

    processes: list[Process] = []
    for index in range(process_count):
        process_id = input(f"Enter process ID for process {index + 1}: ").strip()
        if not process_id:
            process_id = f"P{index + 1}"
        burst_time = read_positive_integer(
            f"Enter CPU burst time for process {process_id}: "
        )
        processes.append(Process(process_id=process_id, burst_time=burst_time))

    schedule, average_waiting, average_turnaround = schedule_sjf(processes)

    print("\nProcess\tBurst Time\tWaiting Time\tTurnaround Time")
    for process in schedule:
        print(
            f"{process.process_id}\t{process.burst_time}\t\t"
            f"{process.waiting_time}\t\t{process.turnaround_time}"
        )

    print(f"\nExecution order: {' -> '.join(p.process_id for p in schedule)}")
    print(f"Average Waiting Time: {average_waiting:.2f}")
    print(f"Average Turnaround Time: {average_turnaround:.2f}")


if __name__ == "__main__":
    main()
