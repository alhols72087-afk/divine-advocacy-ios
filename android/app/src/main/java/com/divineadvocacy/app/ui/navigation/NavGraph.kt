package com.divineadvocacy.app.ui.navigation

import androidx.compose.foundation.layout.padding
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Bookmarks
import androidx.compose.material.icons.filled.Home
import androidx.compose.material.icons.filled.Person
import androidx.compose.material.icons.filled.Work
import androidx.compose.material.icons.outlined.Bookmarks
import androidx.compose.material.icons.outlined.Home
import androidx.compose.material.icons.outlined.Person
import androidx.compose.material.icons.outlined.Work
import androidx.compose.material3.Badge
import androidx.compose.material3.BadgedBox
import androidx.compose.material3.Icon
import androidx.compose.material3.NavigationBar
import androidx.compose.material3.NavigationBarItem
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.getValue
import androidx.compose.ui.Modifier
import androidx.navigation.NavController
import androidx.navigation.NavType
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.currentBackStackEntryAsState
import androidx.navigation.compose.rememberNavController
import androidx.navigation.navArgument
import com.divineadvocacy.app.data.repository.AuthRepository
import com.divineadvocacy.app.data.repository.CaseRepository
import com.divineadvocacy.app.ui.screens.auth.LoginScreen
import com.divineadvocacy.app.ui.screens.cases.CaseDetailScreen
import com.divineadvocacy.app.ui.screens.cases.CasesScreen
import com.divineadvocacy.app.ui.screens.cases.NewCaseScreen
import com.divineadvocacy.app.ui.screens.home.HomeScreen
import com.divineadvocacy.app.ui.screens.onboarding.OnboardingScreen
import com.divineadvocacy.app.ui.screens.profile.ProfileScreen
import com.divineadvocacy.app.ui.screens.resources.ResourcesScreen

@Composable
fun NavGraph() {
    val rootNavController = rememberNavController()
    val authRepository = AuthRepository.get()
    val isAuthenticated by authRepository.isAuthenticated.collectAsState()

    NavHost(
        navController = rootNavController,
        startDestination = if (isAuthenticated) Screen.Main.route else Screen.Onboarding.route
    ) {
        composable(Screen.Onboarding.route) {
            OnboardingScreen(
                onGetStarted = { rootNavController.navigate(Screen.Login.route) }
            )
        }

        composable(Screen.Login.route) {
            LoginScreen(
                onLoginSuccess = {
                    rootNavController.navigate(Screen.Main.route) {
                        popUpTo(Screen.Onboarding.route) { inclusive = true }
                    }
                }
            )
        }

        composable(Screen.Main.route) {
            MainScreen(
                onSignOut = {
                    rootNavController.navigate(Screen.Onboarding.route) {
                        popUpTo(Screen.Main.route) { inclusive = true }
                    }
                }
            )
        }
    }

    LaunchedEffect(isAuthenticated) {
        if (!isAuthenticated) {
            rootNavController.navigate(Screen.Onboarding.route) {
                popUpTo(0) { inclusive = true }
            }
        }
    }
}

@Composable
fun MainScreen(onSignOut: () -> Unit) {
    val navController = rememberNavController()
    val caseRepository = CaseRepository.get()
    val pendingCount by caseRepository.cases.collectAsState()

    val tabs = listOf(
        BottomTab("Home", Icons.Filled.Home, Icons.Outlined.Home, Screen.Home.route),
        BottomTab("Cases", Icons.Filled.Work, Icons.Outlined.Work, Screen.Cases.route),
        BottomTab("Resources", Icons.Filled.Bookmarks, Icons.Outlined.Bookmarks, Screen.Resources.route),
        BottomTab("Profile", Icons.Filled.Person, Icons.Outlined.Person, Screen.Profile.route)
    )

    Scaffold(
        bottomBar = {
            NavigationBar {
                val currentRoute = navController.currentBackStackEntryAsState().value?.destination?.route
                tabs.forEachIndexed { index, tab ->
                    val isSelected = currentRoute == tab.route
                    NavigationBarItem(
                        selected = isSelected,
                        onClick = {
                            if (!isSelected) {
                                navController.navigate(tab.route) {
                                    popUpTo(navController.graph.startDestinationId) { saveState = true }
                                    launchSingleTop = true
                                    restoreState = true
                                }
                            }
                        },
                        icon = {
                            if (index == 1) {
                                val count = pendingCount.count { it.status.name == "PENDING" }
                                BadgedBox(badge = {
                                    if (count > 0) Badge { Text("$count") }
                                }) {
                                    Icon(if (isSelected) tab.selectedIcon else tab.unselectedIcon, tab.label)
                                }
                            } else {
                                Icon(if (isSelected) tab.selectedIcon else tab.unselectedIcon, tab.label)
                            }
                        },
                        label = { Text(tab.label) }
                    )
                }
            }
        }
    ) { innerPadding ->
        NavHost(
            navController = navController,
            startDestination = Screen.Home.route,
            modifier = Modifier.padding(innerPadding)
        ) {
            composable(Screen.Home.route) {
                HomeScreen(onNavigateToCases = { navController.navigate(Screen.Cases.route) })
            }

            composable(Screen.Cases.route) {
                CasesScreen(
                    onNavigateToDetail = { caseId ->
                        navController.navigate(Screen.CaseDetail.createRoute(caseId))
                    },
                    onNavigateToNewCase = { navController.navigate(Screen.NewCase.route) }
                )
            }

            composable(
                route = Screen.CaseDetail.route,
                arguments = listOf(navArgument("caseId") { type = NavType.StringType })
            ) { backStackEntry ->
                val caseId = backStackEntry.arguments?.getString("caseId") ?: return@composable
                CaseDetailScreen(
                    caseId = caseId,
                    onBack = { navController.popBackStack() }
                )
            }

            composable(Screen.NewCase.route) {
                NewCaseScreen(onBack = { navController.popBackStack() })
            }

            composable(Screen.Resources.route) {
                ResourcesScreen()
            }

            composable(Screen.Profile.route) {
                ProfileScreen(onSignOut = onSignOut)
            }
        }
    }
}

private data class BottomTab(
    val label: String,
    val selectedIcon: androidx.compose.ui.graphics.vector.ImageVector,
    val unselectedIcon: androidx.compose.ui.graphics.vector.ImageVector,
    val route: String
)
