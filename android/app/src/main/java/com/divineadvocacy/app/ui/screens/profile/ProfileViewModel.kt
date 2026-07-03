package com.divineadvocacy.app.ui.screens.profile

import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.divineadvocacy.app.data.model.User
import com.divineadvocacy.app.data.repository.AuthRepository
import com.divineadvocacy.app.data.repository.CaseRepository
import kotlinx.coroutines.flow.SharingStarted
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.map
import kotlinx.coroutines.flow.stateIn

class ProfileViewModel : ViewModel() {

    private val authRepository = AuthRepository.get()
    private val caseRepository = CaseRepository.get()

    val currentUser: StateFlow<User?> = authRepository.currentUser
        .stateIn(viewModelScope, SharingStarted.WhileSubscribed(5000), null)

    val totalCases: StateFlow<Int> = caseRepository.cases
        .map { it.size }
        .stateIn(viewModelScope, SharingStarted.WhileSubscribed(5000), 0)

    val activeCasesCount: StateFlow<Int> = caseRepository.cases
        .map { cases -> cases.count { it.status.name == "ACTIVE" } }
        .stateIn(viewModelScope, SharingStarted.WhileSubscribed(5000), 0)

    val resolvedCasesCount: StateFlow<Int> = caseRepository.cases
        .map { cases -> cases.count { it.status.name == "RESOLVED" } }
        .stateIn(viewModelScope, SharingStarted.WhileSubscribed(5000), 0)

    fun updateProfile(name: String, phone: String?, bio: String?) {
        authRepository.updateProfile(name, phone, bio)
    }

    fun signOut() {
        authRepository.signOut()
    }
}
