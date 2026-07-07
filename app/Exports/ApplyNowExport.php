<?php

namespace App\Exports;

use Maatwebsite\Excel\Concerns\FromCollection;
use App\Models\EnrollNow;
use App\Models\BatchLocation;
use Maatwebsite\Excel\Concerns\WithHeadings;
use Maatwebsite\Excel\Concerns\WithMapping;

class ApplyNowExport implements FromCollection, WithHeadings, WithMapping
{
    protected $locations;
    protected $sn = 1; // 👈 Add Counter

    public function __construct()
    {
        $this->locations = BatchLocation::get()
            ->mapWithKeys(function ($loc) {
                return [
                    $loc->id => $loc->address
                ];
            })
            ->toArray();
    }

    public function collection()
    {
        return EnrollNow::with('batch')->latest()->get();
    }

    public function map($row): array
    {
        $batchLocations = is_array($row->batch_location)
            ? $row->batch_location
            : json_decode($row->batch_location, true);

        $locationNames = collect($batchLocations)
            ->map(fn($id) => $this->locations[$id] ?? null)
            ->filter()
            ->implode(', ');

        return [
            $this->sn++, // 👈 SN No added
            $row->order_id,
            $row->course,
            $row->occupation,
            $row->candidate_name,
            $row->phone,
            $row->email,
            optional($row->batch)->batch_name,
            optional($row->batch)->timing,
            $locationNames ?: '-',
            $row->payment_status,
            $row->gender,
            $row->created_at->format('d-m-Y'),
        ];
    }

    public function headings(): array
    {
        return [
            'SN No', // 👈 Add Heading
            'Order ID',
            'Course',
            'Occupation',
            'Candidate Name',
            'Phone',
            'Email',
            'Batch Name',
            'Batch Time',
            'Batch Location',
            'Payment Status',
            'Gender',
            'Apply Date'
        ];
    }
}