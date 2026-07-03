package com.divineadvocacy.app.ui.navigation

sealed class Screen(val route: String) {
    data object Onboarding : Screen("onboarding")
    data object Login : Screen("login")
    data object Main : Screen("main")
    data object Home : Screen("home")
    data object Cases : Screen("cases")
    data object CaseDetail : Screen("case_detail/{caseId}") {
        fun createRoute(caseId: String) = "case_detail/$caseId"
    }
    data object NewCase : Screen("new_case")
    data object Resources : Screen("resources")
    data object Profile : Screen("profile")
}
