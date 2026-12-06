<?php

namespace App\Http\Controllers;

use Illuminate\Support\Facades\DB;
use Illuminate\View\View;

class TimetableController extends Controller
{
    public function index(): View
    {
        $mondayCourses = DB::select(<<<'SQL'
            SELECT period AS "時限", name AS "授業名", teacher AS "担当教員", room AS "教室"
            FROM courses
            WHERE day = 1
            ORDER BY period ASC, code ASC
            SQL);

        $requiredCourses = DB::select(<<<'SQL'
            SELECT name AS "授業名", credits AS "単位数"
            FROM courses
            WHERE required = TRUE
            ORDER BY code ASC
            SQL);

        return view('timetable', [
            'mondayCourses' => $mondayCourses,
            'requiredCourses' => $requiredCourses,
        ]);
    }
}
