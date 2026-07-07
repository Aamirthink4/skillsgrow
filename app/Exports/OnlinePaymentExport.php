<?php

namespace App\Exports;

use Maatwebsite\Excel\Concerns\FromCollection;
use App\Models\OnlinePayment;
use Maatwebsite\Excel\Concerns\WithHeadings;
use Maatwebsite\Excel\Concerns\WithMapping;

class OnlinePaymentExport implements FromCollection , WithHeadings, WithMapping
{
    /**
    * @return \Illuminate\Support\Collection
    */
    public function collection()
    {
         return OnlinePayment::latest()->get();
    }

    public function map($row): array
    {
        return [
            $row->order_id,
            $row->course,
            $row->amount,
            $row->name,
            $row->phone,
            $row->email,
            $row->payment_status,
            $row->created_at->format('d-m-Y'),
        ];
    }

        public function headings(): array
    {
        return [
            'Order ID',
            'Course',
            'Amount',
            'Candidate Name',
            'Phone',
            'Email',
            'Payment Status',
            'Created At'
        ];
    }
}
