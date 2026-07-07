<?php

namespace App\Exports;

use App\Models\WebinarRegistration;
use Maatwebsite\Excel\Concerns\FromCollection;
use Maatwebsite\Excel\Concerns\WithHeadings;

class WebinarExport implements FromCollection, WithHeadings
{
    public function collection()
    {
        return WebinarRegistration::select(
            'order_id',
            'name',
            'email',
            'phone',
            'course',
            'address',

            'created_at'
        )->get();
    }

    public function headings(): array
    {
        return [
            'Registration ID',
            'Name',
            'Email',
            'Phone',
            'Course',
            'Address',

            'Date'
        ];
    }
}
