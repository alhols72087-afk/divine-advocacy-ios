package com.divineadvocacy.app.data.repository

import android.content.Context
import android.content.SharedPreferences
import com.divineadvocacy.app.data.model.AdvocacyCase
import com.divineadvocacy.app.data.model.CaseNote
import com.divineadvocacy.app.data.model.CaseStatus
import com.google.gson.Gson
import com.google.gson.reflect.TypeToken
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow

class CaseRepository private constructor(context: Context) {

    private val prefs: SharedPreferences =
        context.getSharedPreferences("divine_advocacy_cases", Context.MODE_PRIVATE)
    private val gson = Gson()

    private val _cases = MutableStateFlow<List<AdvocacyCase>>(emptyList())
    val cases: StateFlow<List<AdvocacyCase>> = _cases.asStateFlow()

    init {
        loadCases()
    }

    private fun loadCases() {
        val json = prefs.getString(KEY_CASES, null)
        if (json != null) {
            val type = object : TypeToken<List<AdvocacyCase>>() {}.type
            val loaded = runCatching { gson.fromJson<List<AdvocacyCase>>(json, type) }.getOrNull()
            if (!loaded.isNullOrEmpty()) {
                _cases.value = loaded
                return
            }
        }
        _cases.value = AdvocacyCase.sampleData
        persistCases()
    }

    fun addCase(newCase: AdvocacyCase) {
        _cases.value = listOf(newCase) + _cases.value
        persistCases()
    }

    fun updateCase(updated: AdvocacyCase) {
        _cases.value = _cases.value.map { if (it.id == updated.id) updated else it }
        persistCases()
    }

    fun deleteCase(caseId: String) {
        _cases.value = _cases.value.filter { it.id != caseId }
        persistCases()
    }

    fun updateCaseStatus(caseId: String, status: CaseStatus) {
        val updated = _cases.value.find { it.id == caseId }?.copy(
            status = status,
            updatedDate = System.currentTimeMillis()
        ) ?: return
        updateCase(updated)
    }

    fun addNote(caseId: String, note: CaseNote) {
        val case = _cases.value.find { it.id == caseId } ?: return
        val updated = case.copy(
            notes = listOf(note) + case.notes,
            updatedDate = System.currentTimeMillis()
        )
        updateCase(updated)
    }

    val activeCasesCount: Int get() = _cases.value.count { it.status == CaseStatus.ACTIVE }
    val pendingCasesCount: Int get() = _cases.value.count { it.status == CaseStatus.PENDING }
    val resolvedCasesCount: Int get() = _cases.value.count { it.status == CaseStatus.RESOLVED }

    private fun persistCases() {
        prefs.edit().putString(KEY_CASES, gson.toJson(_cases.value)).apply()
    }

    companion object {
        private const val KEY_CASES = "cases_list"
        private lateinit var instance: CaseRepository

        fun init(context: Context) {
            instance = CaseRepository(context.applicationContext)
        }

        fun get(): CaseRepository = instance
    }
}
