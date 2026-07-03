package com.divineadvocacy.app.ui.screens.cases

import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.divineadvocacy.app.data.model.AdvocacyCase
import com.divineadvocacy.app.data.model.CaseNote
import com.divineadvocacy.app.data.model.CasePriority
import com.divineadvocacy.app.data.model.CaseStatus
import com.divineadvocacy.app.data.model.CaseType
import com.divineadvocacy.app.data.repository.CaseRepository
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.SharingStarted
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.combine
import kotlinx.coroutines.flow.stateIn

class CasesViewModel : ViewModel() {

    private val caseRepository = CaseRepository.get()

    val searchQuery = MutableStateFlow("")
    val selectedStatus = MutableStateFlow<CaseStatus?>(null)

    val filteredCases: StateFlow<List<AdvocacyCase>> = combine(
        caseRepository.cases,
        searchQuery,
        selectedStatus
    ) { cases, query, status ->
        cases
            .filter { status == null || it.status == status }
            .filter { query.isBlank() || it.title.contains(query, ignoreCase = true) || it.clientName.contains(query, ignoreCase = true) }
    }.stateIn(viewModelScope, SharingStarted.WhileSubscribed(5000), emptyList())

    fun getCaseById(id: String): AdvocacyCase? =
        caseRepository.cases.value.firstOrNull { it.id == id }

    fun updateStatus(caseId: String, status: CaseStatus) =
        caseRepository.updateCaseStatus(caseId, status)

    fun addNote(caseId: String, content: String, author: String = "You") =
        caseRepository.addNote(caseId, CaseNote(content = content, author = author))

    fun deleteCase(caseId: String) =
        caseRepository.deleteCase(caseId)

    fun createCase(
        title: String,
        description: String,
        type: CaseType,
        clientName: String,
        priority: CasePriority
    ) {
        caseRepository.addCase(
            AdvocacyCase(
                title = title,
                description = description,
                type = type,
                clientName = clientName,
                priority = priority
            )
        )
    }
}
