@extends('layouts.admin.master')

@section('content')


<div class="page-title">
    <h1>Dashboard Overview</h1>
</div>
<div class="filter-bar mb-4">
    <form method="GET">
        <div class="filter-box">

            <div class="filter-group">
                <label>From Date</label>
                <input type="date" name="from_date"
                    value="{{ request('from_date') }}">
            </div>

            <div class="filter-group">
                <label>To Date</label>
                <input type="date" name="to_date"
                    value="{{ request('to_date') }}">
            </div>

            <button type="submit" class="btn-filter">
                Filter
            </button>

            <a href="{{ url()->current() }}" class="btn-reset">
                Reset
            </a>

        </div>
    </form>
</div>

<!-- ================= CARDS ================= -->

<div class="dashboard-cards">

    <a href="{{ route('admin.apply-now-details.index') }}" class="card-link">
        <div class="card">
            <div class="card-icon bg-blue">
                <i class="fas fa-user-graduate"></i>
            </div>
            <div class="card-info">
                <h3>{{ $enrollCount ?? 0 }}</h3>
                <p>Total Course Enroll </p>
            </div>
        </div>
    </a>

    <a href="{{ route('admin.webinars.index') }}" class="card-link">
        <div class="card">
            <div class="card-icon bg-green">
                <i class="fas fa-video"></i>
            </div>
            <div class="card-info">
                <h3>{{ $webinarCount ?? 0 }}</h3>
                <p>Total Webinars</p>
            </div>
        </div>
    </a>

    <a href="{{ route('admin.staff.hire') }}" class="card-link">
        <div class="card">
            <div class="card-icon bg-orange">
                <i class="fas fa-user-tie"></i>
            </div>
            <div class="card-info">
                <h3>{{ $hireStaffCount ?? 0 }}</h3>
                <p>Total Hire Staff</p>
            </div>
        </div>
    </a>

    <a href="{{ route('admin.job.applications') }}" class="card-link">
        <div class="card">
            <div class="card-icon bg-purple">
                <i class="fas fa-briefcase"></i>
            </div>
            <div class="card-info">
                <h3>{{ $jobAppCount ?? 0 }}</h3>
                <p>Total Job Applications</p>
            </div>
        </div>
    </a>

    <a href="{{ route('admin.online-payment-details.index') }}" class="card-link">
        <div class="card">
            <div class="card-icon bg-blue">
                <i class="fas fa-credit-card"></i>
            </div>
            <div class="card-info">
                <h3>{{ $paymentCount ?? 0 }}</h3>
                <p>Total Online Payments</p>
            </div>
        </div>
    </a>

    <a href="{{ route('admin.placements.index') }}" class="card-link">
        <div class="card">
            <div class="card-icon bg-green">
                <i class="fas fa-building"></i>
            </div>
            <div class="card-info">
                <h3>{{ $placementCount ?? 0 }}</h3>
                <p>Total Placements</p>
            </div>
        </div>
    </a>

    <a href="{{ route('admin.batches.index') }}" class="card-link">
        <div class="card">
            <div class="card-icon bg-orange">
                <i class="fas fa-layer-group"></i>
            </div>
            <div class="card-info">
                <h3>{{ $batchCount ?? 0 }}</h3>
                <p>Total Batches</p>
            </div>
        </div>
    </a>

    <a href="{{ route('admin.contact-us.index') }}" class="card-link">
        <div class="card">
            <div class="card-icon bg-purple">
                <i class="fas fa-envelope"></i>
            </div>
            <div class="card-info">
                <h3>{{ $contactCount ?? 0 }}</h3>
                <p>Total Enquiries</p>
            </div>
        </div>
    </a>

</div>


<!-- ================= CHART SECTION ================= -->

<div class="chart-row">

    <div class="chart-box">
        <h4>Records Distribution</h4>
        <canvas id="pieChart"></canvas>
    </div>

    <div class="chart-box">
        <h4>Records Comparison</h4>
        <canvas id="barChart"></canvas>
    </div>

</div>


<!-- ================= CHART JS ================= -->

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<script>
    const labels = @json($pieLabels);
    const values = @json($pieValues);

    /* PIE CHART */
    new Chart(document.getElementById('pieChart'), {
        type: 'pie',
        data: {
            labels: labels,
            datasets: [{
                data: values,
                backgroundColor: [
                    '#3b82f6',
                    '#10b981',
                    '#f59e0b',
                    '#8b5cf6',
                    '#ef4444',
                    '#14b8a6',
                    '#6366f1',
                    '#f97316'
                ]
            }]
        }
    });

    /* BAR CHART */
    new Chart(document.getElementById('barChart'), {
        type: 'bar',
        data: {
            labels: labels,
            datasets: [{
                label: 'Total Records',
                data: values,
                backgroundColor: [
                    '#3b82f6',
                    '#10b981',
                    '#f59e0b',
                    '#8b5cf6',
                    '#ef4444',
                    '#14b8a6',
                    '#6366f1',
                    '#f97316'
                ]
            }]
        },
        options: {
            responsive: true,
            plugins: {
                legend: {
                    display: false
                }
            }
        }
    });
</script>

@endsection