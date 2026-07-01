package com.divineadvocacy.app.data.model

import java.util.UUID

enum class NotificationType(val displayName: String) {
    CASE_UPDATE("Case Update"),
    DEADLINE("Deadline"),
    MESSAGE("Message"),
    ALERT("Alert"),
    SYSTEM("System")
}

data class AppNotification(
    val id: String = UUID.randomUUID().toString(),
    val title: String,
    val message: String,
    val type: NotificationType,
    val isRead: Boolean = false,
    val createdDate: Long = System.currentTimeMillis(),
    val relatedCaseId: String? = null
) {
    companion object {
        val sampleData: List<AppNotification>
            get() = listOf(
                AppNotification(
                    title = "Case Status Updated",
                    message = "Wrongful Termination Case has been moved to Active.",
                    type = NotificationType.CASE_UPDATE
                ),
                AppNotification(
                    title = "Upcoming Deadline",
                    message = "Eviction Defense response is due in 3 days.",
                    type = NotificationType.DEADLINE
                ),
                AppNotification(
                    title = "New Resource Available",
                    message = "Updated EEOC guidelines are now in the Resources section.",
                    type = NotificationType.SYSTEM,
                    isRead = true
                )
            )
    }
}
