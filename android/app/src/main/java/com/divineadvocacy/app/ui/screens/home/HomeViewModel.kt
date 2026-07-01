package com.divineadvocacy.app.ui.screens.home

import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.divineadvocacy.app.data.model.AdvocacyCase
import com.divineadvocacy.app.data.model.LegalResource
import com.divineadvocacy.app.data.model.User
import com.divineadvocacy.app.data.repository.AuthRepository
import com.divineadvocacy.app.data.repository.CaseRepository
import com.divineadvocacy.app.data.repository.ResourceRepository
import kotlinx.coroutines.flow.SharingStarted
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.map
import kotlinx.coroutines.flow.stateIn

class HomeViewModel : ViewModel() {

    private val authRepository = AuthRepository.get()
    private val caseRepository = CaseRepository.get()
    private val resourceRepository = ResourceRepository.get()

    val currentUser: StateFlow<User?> = authRepository.currentUser
        .stateIn(viewModelScope, SharingStarted.WhileSubscribed(5000), null)

    val recentCases: StateFlow<List<AdvocacyCase>> = caseRepository.cases
        .map { it.take(3) }
        .stateIn(viewModelScope, SharingStarted.WhileSubscribed(5000), emptyList())

    val activeCasesCount: StateFlow<Int> = caseRepository.cases
        .map { cases -> cases.count { it.status.name == "ACTIVE" } }
        .stateIn(viewModelScope, SharingStarted.WhileSubscribed(5000), 0)

    val pendingCasesCount: StateFlow<Int> = caseRepository.cases
        .map { cases -> cases.count { it.status.name == "PENDING" } }
        .stateIn(viewModelScope, SharingStarted.WhileSubscribed(5000), 0)

    val resolvedCasesCount: StateFlow<Int> = caseRepository.cases
        .map { cases -> cases.count { it.status.name == "RESOLVED" } }
        .stateIn(viewModelScope, SharingStarted.WhileSubscribed(5000), 0)

    val featuredResources: List<LegalResource>
        get() = resourceRepository.featuredResources
}
