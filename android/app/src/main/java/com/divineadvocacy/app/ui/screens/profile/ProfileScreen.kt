package com.divineadvocacy.app.ui.screens.profile

import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.AccountCircle
import androidx.compose.material.icons.filled.Business
import androidx.compose.material.icons.filled.Edit
import androidx.compose.material.icons.filled.ExitToApp
import androidx.compose.material.icons.filled.HelpOutline
import androidx.compose.material.icons.filled.Info
import androidx.compose.material.icons.filled.Lock
import androidx.compose.material.icons.filled.Notifications
import androidx.compose.material.icons.filled.StarRate
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Divider
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Icon
import androidx.compose.material3.LargeTopAppBar
import androidx.compose.material3.ListItem
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.ModalBottomSheet
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.material3.TopAppBarDefaults
import androidx.compose.material3.rememberModalBottomSheetState
import androidx.compose.runtime.Composable
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.input.nestedscroll.nestedScroll
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.lifecycle.viewmodel.compose.viewModel
import com.divineadvocacy.app.ui.theme.GoldAccent
import com.divineadvocacy.app.ui.theme.NavyBlue
import kotlinx.coroutines.launch

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun ProfileScreen(
    onSignOut: () -> Unit,
    viewModel: ProfileViewModel = viewModel()
) {
    val user by viewModel.currentUser.collectAsState()
    val totalCases by viewModel.totalCases.collectAsState()
    val activeCases by viewModel.activeCasesCount.collectAsState()
    val resolvedCases by viewModel.resolvedCasesCount.collectAsState()
    var showSignOutDialog by remember { mutableStateOf(false) }
    var showEditSheet by remember { mutableStateOf(false) }
    val scrollBehavior = TopAppBarDefaults.exitUntilCollapsedScrollBehavior()
    val sheetState = rememberModalBottomSheetState()
    val scope = rememberCoroutineScope()

    Scaffold(
        modifier = Modifier.nestedScroll(scrollBehavior.nestedScrollConnection),
        topBar = {
            LargeTopAppBar(
                title = { Text("Profile", fontWeight = FontWeight.Bold) },
                scrollBehavior = scrollBehavior
            )
        }
    ) { innerPadding ->
        Column(
            modifier = Modifier
                .fillMaxSize()
                .padding(innerPadding)
                .verticalScroll(rememberScrollState()),
            verticalArrangement = Arrangement.spacedBy(16.dp)
        ) {
            // Avatar + info
            Column(
                modifier = Modifier
                    .fillMaxWidth()
                    .padding(horizontal = 16.dp)
                    .clip(RoundedCornerShape(20.dp))
                    .background(MaterialTheme.colorScheme.surface)
                    .padding(24.dp),
                horizontalAlignment = Alignment.CenterHorizontally,
                verticalArrangement = Arrangement.spacedBy(8.dp)
            ) {
                Box(
                    contentAlignment = Alignment.Center,
                    modifier = Modifier
                        .size(88.dp)
                        .clip(CircleShape)
                        .background(NavyBlue)
                ) {
                    Text(
                        user?.avatarInitials ?: "?",
                        fontSize = 32.sp,
                        fontWeight = FontWeight.Bold,
                        color = Color.White
                    )
                }

                Text(user?.name ?: "", style = MaterialTheme.typography.titleLarge, fontWeight = FontWeight.Bold)
                Text(user?.email ?: "", color = MaterialTheme.colorScheme.onSurfaceVariant)

                if (user?.organization?.isNotBlank() == true) {
                    Row(
                        horizontalArrangement = Arrangement.spacedBy(4.dp),
                        verticalAlignment = Alignment.CenterVertically
                    ) {
                        Icon(Icons.Default.Business, null, modifier = Modifier.size(14.dp), tint = MaterialTheme.colorScheme.onSurfaceVariant)
                        Text(user!!.organization, fontSize = 14.sp, color = MaterialTheme.colorScheme.onSurfaceVariant)
                    }
                }

                Box(
                    modifier = Modifier
                        .clip(RoundedCornerShape(20.dp))
                        .background(NavyBlue.copy(0.08f))
                        .padding(horizontal = 14.dp, vertical = 5.dp)
                ) {
                    Text(user?.role?.displayName ?: "", fontSize = 12.sp, fontWeight = FontWeight.SemiBold, color = NavyBlue)
                }

                TextButton(onClick = { showEditSheet = true }) {
                    Icon(Icons.Default.Edit, null, modifier = Modifier.size(16.dp))
                    Text(" Edit Profile", fontWeight = FontWeight.Medium)
                }
            }

            // Stats row
            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .padding(horizontal = 16.dp)
                    .clip(RoundedCornerShape(16.dp))
                    .background(MaterialTheme.colorScheme.surface)
                    .padding(vertical = 16.dp),
                horizontalArrangement = Arrangement.SpaceEvenly
            ) {
                StatCell("$totalCases", "Total")
                VerticalDivider()
                StatCell("$activeCases", "Active")
                VerticalDivider()
                StatCell("$resolvedCases", "Resolved")
            }

            // Account settings
            SettingsGroup(
                title = "Account",
                items = listOf(
                    SettingsItem(Icons.Default.AccountCircle, "Edit Profile", NavyBlue) { showEditSheet = true },
                    SettingsItem(Icons.Default.Notifications, "Notifications", Color(0xFFFF9800)) {},
                    SettingsItem(Icons.Default.Lock, "Privacy & Security", Color(0xFF4CAF50)) {}
                )
            )

            // App settings
            SettingsGroup(
                title = "App",
                items = listOf(
                    SettingsItem(Icons.Default.HelpOutline, "Help & Support", Color(0xFF9C27B0)) {},
                    SettingsItem(Icons.Default.StarRate, "Rate the App", GoldAccent) {},
                    SettingsItem(Icons.Default.Info, "About", Color(0xFF9E9E9E)) {}
                )
            )

            // Sign out
            Box(
                modifier = Modifier
                    .fillMaxWidth()
                    .padding(horizontal = 16.dp)
                    .clip(RoundedCornerShape(14.dp))
                    .background(MaterialTheme.colorScheme.surface)
            ) {
                ListItem(
                    headlineContent = { Text("Sign Out", color = MaterialTheme.colorScheme.error) },
                    leadingContent = {
                        Icon(Icons.Default.ExitToApp, null, tint = MaterialTheme.colorScheme.error)
                    },
                    modifier = Modifier.clip(RoundedCornerShape(14.dp)).fillMaxWidth()
                        .background(MaterialTheme.colorScheme.surface)
                        .run {
                            androidx.compose.foundation.clickable { showSignOutDialog = true }
                        }
                )
            }

            Box(Modifier.padding(bottom = 16.dp))
        }
    }

    if (showSignOutDialog) {
        AlertDialog(
            onDismissRequest = { showSignOutDialog = false },
            title = { Text("Sign Out") },
            text = { Text("Are you sure you want to sign out of Divine Advocacy?") },
            confirmButton = {
                TextButton(onClick = {
                    showSignOutDialog = false
                    viewModel.signOut()
                    onSignOut()
                }) { Text("Sign Out", color = MaterialTheme.colorScheme.error) }
            },
            dismissButton = {
                TextButton(onClick = { showSignOutDialog = false }) { Text("Cancel") }
            }
        )
    }

    if (showEditSheet) {
        ModalBottomSheet(
            onDismissRequest = { showEditSheet = false },
            sheetState = sheetState
        ) {
            EditProfileContent(
                initialName = user?.name ?: "",
                initialPhone = user?.phone ?: "",
                initialBio = user?.bio ?: "",
                onSave = { name, phone, bio ->
                    viewModel.updateProfile(name, phone, bio)
                    scope.launch { sheetState.hide() }.invokeOnCompletion { showEditSheet = false }
                }
            )
        }
    }
}

@Composable
private fun EditProfileContent(
    initialName: String,
    initialPhone: String,
    initialBio: String,
    onSave: (String, String?, String?) -> Unit
) {
    var name by rememberSaveable { mutableStateOf(initialName) }
    var phone by rememberSaveable { mutableStateOf(initialPhone) }
    var bio by rememberSaveable { mutableStateOf(initialBio) }

    Column(
        modifier = Modifier
            .padding(horizontal = 20.dp)
            .padding(bottom = 40.dp),
        verticalArrangement = Arrangement.spacedBy(16.dp)
    ) {
        Text("Edit Profile", style = MaterialTheme.typography.titleLarge, fontWeight = FontWeight.Bold)

        OutlinedTextField(value = name, onValueChange = { name = it }, label = { Text("Full Name") }, modifier = Modifier.fillMaxWidth(), singleLine = true, shape = RoundedCornerShape(12.dp))
        OutlinedTextField(value = phone, onValueChange = { phone = it }, label = { Text("Phone Number") }, modifier = Modifier.fillMaxWidth(), singleLine = true, shape = RoundedCornerShape(12.dp))
        OutlinedTextField(value = bio, onValueChange = { bio = it }, label = { Text("Bio") }, modifier = Modifier.fillMaxWidth(), minLines = 3, shape = RoundedCornerShape(12.dp))

        TextButton(
            onClick = { onSave(name, phone.takeIf { it.isNotBlank() }, bio.takeIf { it.isNotBlank() }) },
            enabled = name.isNotBlank(),
            modifier = Modifier.fillMaxWidth()
        ) {
            Text("Save Changes", fontWeight = FontWeight.SemiBold)
        }
    }
}

@Composable
private fun StatCell(value: String, label: String) {
    Column(horizontalAlignment = Alignment.CenterHorizontally, verticalArrangement = Arrangement.spacedBy(2.dp)) {
        Text(value, style = MaterialTheme.typography.headlineSmall, fontWeight = FontWeight.Bold)
        Text(label, fontSize = 12.sp, fontWeight = FontWeight.Medium, color = MaterialTheme.colorScheme.onSurfaceVariant)
    }
}

@Composable
private fun VerticalDivider() {
    Box(
        modifier = Modifier
            .size(width = 1.dp, height = 36.dp)
            .background(MaterialTheme.colorScheme.outlineVariant)
    )
}

private data class SettingsItem(
    val icon: ImageVector,
    val label: String,
    val color: Color,
    val action: () -> Unit
)

@Composable
private fun SettingsGroup(title: String, items: List<SettingsItem>) {
    Column(
        modifier = Modifier.padding(horizontal = 16.dp)
    ) {
        Text(
            title.uppercase(),
            fontSize = 11.sp,
            fontWeight = FontWeight.SemiBold,
            color = MaterialTheme.colorScheme.onSurfaceVariant,
            modifier = Modifier.padding(horizontal = 4.dp, vertical = 8.dp)
        )
        Column(
            modifier = Modifier
                .clip(RoundedCornerShape(14.dp))
                .background(MaterialTheme.colorScheme.surface)
        ) {
            items.forEachIndexed { index, item ->
                ListItem(
                    headlineContent = { Text(item.label) },
                    leadingContent = {
                        Box(
                            contentAlignment = Alignment.Center,
                            modifier = Modifier
                                .size(30.dp)
                                .clip(RoundedCornerShape(7.dp))
                                .background(item.color)
                        ) {
                            Icon(item.icon, null, modifier = Modifier.size(16.dp), tint = Color.White)
                        }
                    },
                    modifier = Modifier
                        .clip(
                            when (index) {
                                0 -> RoundedCornerShape(topStart = 14.dp, topEnd = 14.dp)
                                items.size - 1 -> RoundedCornerShape(bottomStart = 14.dp, bottomEnd = 14.dp)
                                else -> RoundedCornerShape(0.dp)
                            }
                        )
                        .fillMaxWidth()
                        .run { androidx.compose.foundation.clickable { item.action() } }
                )
                if (index < items.size - 1) {
                    HorizontalDivider(modifier = Modifier.padding(start = 56.dp))
                }
            }
        }
    }
}
