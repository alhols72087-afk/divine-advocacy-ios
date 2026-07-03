package com.divineadvocacy.app

import android.app.Application
import com.divineadvocacy.app.data.repository.AuthRepository
import com.divineadvocacy.app.data.repository.CaseRepository
import com.divineadvocacy.app.data.repository.ResourceRepository

class DivineAdvocacyApp : Application() {

    override fun onCreate() {
        super.onCreate()
        // Initialize singletons with application context
        AuthRepository.init(this)
        CaseRepository.init(this)
        ResourceRepository.init(this)
    }
}
