<?php

namespace App\Exports;

use App\Models\JobApplication;
use Maatwebsite\Excel\Concerns\FromCollection;
use Maatwebsite\Excel\Concerns\WithHeadings;
use Maatwebsite\Excel\Concerns\WithMapping;

class JobApplicationsExport implements FromCollection, WithHeadings, WithMapping
{
    public function collection()
    {
        return JobApplication::latest()->get();
    }

    public function headings(): array
    {
        return [
            'Name',
            'Phone',
            'Email',
            'State',
            'District',
            'Apply For',
            'Experience',
            'OTP Verified',
            'Applied At',
        ];
    }

    public function map($app): array
    {
        return [
            $app->name,
            $app->phone,
            $app->email,
            $app->state,
            $app->district,
            ucfirst(str_replace('_',' ', $app->apply_for)),
            $app->experience,
            $app->otp_verified ? 'Yes' : 'No',
            $app->created_at?->format('d-m-Y H:i'),
        ];
    }
}
