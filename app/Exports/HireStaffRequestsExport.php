<?php

namespace App\Exports;

use App\Models\HireStaffRequest;
use Maatwebsite\Excel\Concerns\FromCollection;
use Maatwebsite\Excel\Concerns\WithHeadings;
use Maatwebsite\Excel\Concerns\WithMapping;

class HireStaffRequestsExport implements FromCollection, WithHeadings, WithMapping
{
    public function collection()
    {
        return HireStaffRequest::latest()->get();
    }

    public function headings(): array
    {
        return [
            'Company Name',
            'Contact Person',
            'Mobile',
            'Email',
            'Address',
            'State',
            'District',
            'Hiring For',
            'Experience',
            'Openings',
            'Submitted At',
        ];
    }

    public function map($r): array
    {
        return [
            $r->company_name,
            $r->contact_person,
            $r->mobile,
            $r->email,
            $r->address,
            $r->state,
            $r->district,
            ucfirst(str_replace('_',' ', $r->hiring_for)),
            $r->experience,
            $r->openings,
            $r->created_at?->format('d-m-Y H:i'),
        ];
    }
}
