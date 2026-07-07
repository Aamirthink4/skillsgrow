<?php

namespace App\Exports;

use Maatwebsite\Excel\Concerns\FromCollection;
use App\Models\Contact;
use Maatwebsite\Excel\Concerns\WithHeadings;
use Maatwebsite\Excel\Concerns\WithMapping;

class ContactExport implements FromCollection , WithHeadings, WithMapping
{
    /**
    * @return \Illuminate\Support\Collection
    */
    public function collection()
    {
         return Contact::latest()->get();
    }

    public function map($row): array
    {
        return [
            $row->name,
            $row->email,
            $row->phone,
            $row->message,
            $row->created_at->format('d-m-Y'),
        ];
    }

        public function headings(): array
    {
        return [
            'Name',
            'Email',
            'Phone',
            'Message',
            'Created At'
        ];
    }
}
