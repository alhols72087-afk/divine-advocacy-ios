package com.divineadvocacy.app.data.model

import java.util.UUID

enum class ResourceCategory(val displayName: String, val iconName: String) {
    LEGAL_GUIDES("Legal Guides", "book"),
    TEMPLATES("Templates", "description"),
    CONTACTS("Contacts", "contacts"),
    ARTICLES("Articles", "article"),
    VIDEOS("Videos", "play_circle")
}

data class LegalResource(
    val id: String = UUID.randomUUID().toString(),
    val title: String,
    val description: String,
    val category: ResourceCategory,
    val tags: List<String> = emptyList(),
    val isFeatured: Boolean = false,
    val url: String? = null,
    val publishedDate: Long = System.currentTimeMillis(),
    val readTimeMinutes: Int = 5
) {
    companion object {
        val sampleData: List<LegalResource>
            get() = listOf(
                LegalResource(
                    title = "Know Your Employment Rights",
                    description = "A comprehensive guide to understanding your rights as an employee, including wrongful termination, harassment, and discrimination protections.",
                    category = ResourceCategory.LEGAL_GUIDES,
                    tags = listOf("Employment", "Rights", "Workplace"),
                    isFeatured = true,
                    readTimeMinutes = 12
                ),
                LegalResource(
                    title = "Tenant Rights Handbook",
                    description = "Essential information for renters about eviction protections, security deposits, habitability standards, and how to fight back legally.",
                    category = ResourceCategory.LEGAL_GUIDES,
                    tags = listOf("Housing", "Tenant", "Eviction"),
                    isFeatured = true,
                    readTimeMinutes = 15
                ),
                LegalResource(
                    title = "Demand Letter Template",
                    description = "Professional demand letter template for employment disputes. Fully customizable for wrongful termination, wage theft, and harassment cases.",
                    category = ResourceCategory.TEMPLATES,
                    tags = listOf("Employment", "Template", "Legal Letter"),
                    readTimeMinutes = 3
                ),
                LegalResource(
                    title = "Immigration Visa Guide",
                    description = "Step-by-step guide to understanding visa types, application processes, documentation requirements, and common pitfalls to avoid.",
                    category = ResourceCategory.LEGAL_GUIDES,
                    tags = listOf("Immigration", "Visa", "Documentation"),
                    readTimeMinutes = 20
                ),
                LegalResource(
                    title = "EEOC Discrimination Complaint",
                    description = "Template and walkthrough for filing discrimination complaints with the EEOC and corresponding state agencies.",
                    category = ResourceCategory.TEMPLATES,
                    tags = listOf("Discrimination", "EEOC", "Civil Rights"),
                    readTimeMinutes = 5
                ),
                LegalResource(
                    title = "Understanding Your Civil Rights",
                    description = "An overview of civil rights protections under federal and state law, including the Civil Rights Act, ADA, and related legislation.",
                    category = ResourceCategory.ARTICLES,
                    tags = listOf("Civil Rights", "Federal Law", "Protections"),
                    readTimeMinutes = 8
                ),
                LegalResource(
                    title = "Free Legal Aid Directory",
                    description = "Nationwide directory of legal aid societies, pro bono clinics, and nonprofit law offices offering free or reduced-cost services.",
                    category = ResourceCategory.CONTACTS,
                    tags = listOf("Legal Aid", "Pro Bono", "Free Services"),
                    isFeatured = true,
                    readTimeMinutes = 2
                )
            )
    }
}
