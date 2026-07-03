package com.divineadvocacy.app.ui.screens.resources

import androidx.lifecycle.ViewModel
import com.divineadvocacy.app.data.model.LegalResource
import com.divineadvocacy.app.data.model.ResourceCategory
import com.divineadvocacy.app.data.repository.ResourceRepository
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.combine

class ResourcesViewModel : ViewModel() {

    private val resourceRepository = ResourceRepository.get()

    val searchQuery = MutableStateFlow("")
    val selectedCategory = MutableStateFlow<ResourceCategory?>(null)

    val filteredResources = combine(searchQuery, selectedCategory) { query, category ->
        resourceRepository.filteredResources(query, category)
    }

    val featuredResources: List<LegalResource>
        get() = resourceRepository.featuredResources

    fun setCategory(category: ResourceCategory?) {
        selectedCategory.value = category
    }
}
