package com.divineadvocacy.app.data.model

import java.util.UUID

enum class UserRole(val displayName: String) {
    ADVOCATE("Advocate"),
    PARALEGAL("Paralegal"),
    ATTORNEY("Attorney"),
    VOLUNTEER("Volunteer"),
    ADMIN("Admin")
}

data class User(
    val id: String = UUID.randomUUID().toString(),
    val name: String,
    val email: String,
    val role: UserRole,
    val organization: String,
    val phone: String? = null,
    val bio: String? = null,
    val joinedDate: Long = System.currentTimeMillis()
) {
    val avatarInitials: String
        get() = name.trim().split(" ")
            .take(2)
            .mapNotNull { it.firstOrNull()?.uppercaseChar() }
            .joinToString("")

    companion object {
        val sample: User
            get() = User(
                name = "Alexandra Reed",
                email = "alex.reed@divineadvocacy.org",
                role = UserRole.ADVOCATE,
                organization = "Divine Advocacy Network",
                phone = "+1 (555) 012-3456",
                bio = "Passionate advocate for equal justice and civil rights with over 10 years of experience."
            )
    }
}
