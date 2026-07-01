package com.divineadvocacy.app.data.repository

import android.content.Context
import android.content.SharedPreferences
import com.divineadvocacy.app.data.model.User
import com.google.gson.Gson
import kotlinx.coroutines.delay
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow

class AuthRepository private constructor(context: Context) {

    private val prefs: SharedPreferences =
        context.getSharedPreferences("divine_advocacy_auth", Context.MODE_PRIVATE)
    private val gson = Gson()

    private val _currentUser = MutableStateFlow<User?>(null)
    val currentUser: StateFlow<User?> = _currentUser.asStateFlow()

    private val _isAuthenticated = MutableStateFlow(false)
    val isAuthenticated: StateFlow<Boolean> = _isAuthenticated.asStateFlow()

    private val _isLoading = MutableStateFlow(false)
    val isLoading: StateFlow<Boolean> = _isLoading.asStateFlow()

    private val _errorMessage = MutableStateFlow<String?>(null)
    val errorMessage: StateFlow<String?> = _errorMessage.asStateFlow()

    init {
        loadStoredSession()
    }

    private fun loadStoredSession() {
        val json = prefs.getString(KEY_USER, null) ?: return
        val user = runCatching { gson.fromJson(json, User::class.java) }.getOrNull() ?: return
        _currentUser.value = user
        _isAuthenticated.value = true
    }

    suspend fun signIn(email: String, password: String) {
        _isLoading.value = true
        _errorMessage.value = null
        delay(1200)

        if (email.trim().equals("demo@divineadvocacy.org", ignoreCase = true) && password == "demo123") {
            val user = User.sample
            _currentUser.value = user
            _isAuthenticated.value = true
            persistSession(user)
        } else {
            _errorMessage.value = "Invalid credentials. Use demo@divineadvocacy.org / demo123"
        }

        _isLoading.value = false
    }

    fun signOut() {
        _currentUser.value = null
        _isAuthenticated.value = false
        prefs.edit().remove(KEY_USER).apply()
    }

    fun updateProfile(name: String, phone: String?, bio: String?) {
        val updated = _currentUser.value?.copy(
            name = name,
            phone = phone?.takeIf { it.isNotBlank() },
            bio = bio?.takeIf { it.isNotBlank() }
        ) ?: return
        _currentUser.value = updated
        persistSession(updated)
    }

    fun clearError() {
        _errorMessage.value = null
    }

    private fun persistSession(user: User) {
        prefs.edit().putString(KEY_USER, gson.toJson(user)).apply()
    }

    companion object {
        private const val KEY_USER = "current_user"
        private lateinit var instance: AuthRepository

        fun init(context: Context) {
            instance = AuthRepository(context.applicationContext)
        }

        fun get(): AuthRepository = instance
    }
}
