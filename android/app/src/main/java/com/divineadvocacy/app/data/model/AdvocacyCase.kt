package com.divineadvocacy.app.data.model

import java.util.UUID

enum class CaseStatus(val displayName: String) {
    NEW("New"),
    ACTIVE("Active"),
    PENDING("Pending"),
    RESOLVED("Resolved"),
    CLOSED("Closed");

    companion object {
        fun fromName(name: String) = entries.firstOrNull { it.name == name } ?: NEW
    }
}

enum class CaseType(val displayName: String) {
    EMPLOYMENT("Employment"),
    HOUSING("Housing"),
    IMMIGRATION("Immigration"),
    FAMILY_LAW("Family Law"),
    CIVIL_RIGHTS("Civil Rights"),
    CONSUMER_RIGHTS("Consumer Rights"),
    OTHER("Other");

    companion object {
        fun fromName(name: String) = entries.firstOrNull { it.name == name } ?: OTHER
    }
}

enum class CasePriority(val displayName: String) {
    LOW("Low"),
    MEDIUM("Medium"),
    HIGH("High"),
    URGENT("Urgent");

    companion object {
        fun fromName(name: String) = entries.firstOrNull { it.name == name } ?: MEDIUM
    }
}

data class CaseNote(
    val id: String = UUID.randomUUID().toString(),
    val content: String,
    val author: String,
    val createdDate: Long = System.currentTimeMillis()
)

data class AdvocacyCase(
    val id: String = UUID.randomUUID().toString(),
    val title: String,
    val description: String,
    val type: CaseType,
    val status: CaseStatus = CaseStatus.NEW,
    val clientName: String,
    val priority: CasePriority = CasePriority.MEDIUM,
    val createdDate: Long = System.currentTimeMillis(),
    val updatedDate: Long = System.currentTimeMillis(),
    val notes: List<CaseNote> = emptyList()
) {
    companion object {
        val sampleData: List<AdvocacyCase>
            get() = listOf(
                AdvocacyCase(
                    title = "Wrongful Termination Case",
                    description = "Client was terminated without proper notice and severance pay after 8 years of service.",
                    type = CaseType.EMPLOYMENT,
                    status = CaseStatus.ACTIVE,
                    clientName = "John Martinez",
                    priority = CasePriority.HIGH
                ),
                AdvocacyCase(
                    title = "Unlawful Eviction Defense",
                    description = "Tenant facing eviction without the legally required 30-day notice period.",
                    type = CaseType.HOUSING,
                    status = CaseStatus.PENDING,
                    clientName = "Sarah Johnson",
                    priority = CasePriority.URGENT
                ),
                AdvocacyCase(
                    title = "Work Visa Application",
                    description = "Assistance with H-1B visa documentation, employer sponsorship, and USCIS filing.",
                    type = CaseType.IMMIGRATION,
                    status = CaseStatus.NEW,
                    clientName = "Wei Chen",
                    priority = CasePriority.MEDIUM
                ),
                AdvocacyCase(
                    title = "Child Custody Mediation",
                    description = "Negotiating fair custody arrangement with focus on child well-being.",
                    type = CaseType.FAMILY_LAW,
                    status = CaseStatus.ACTIVE,
                    clientName = "Emma Williams",
                    priority = CasePriority.HIGH
                ),
                AdvocacyCase(
                    title = "Workplace Discrimination Complaint",
                    description = "Filing EEOC complaint for documented racial discrimination in promotions.",
                    type = CaseType.CIVIL_RIGHTS,
                    status = CaseStatus.RESOLVED,
                    clientName = "David Thompson",
                    priority = CasePriority.MEDIUM
                )
            )
    }
}
