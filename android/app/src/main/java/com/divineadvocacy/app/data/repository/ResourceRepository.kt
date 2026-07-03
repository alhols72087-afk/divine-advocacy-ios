package com.divineadvocacy.app.data.repository

import android.content.Context
import com.divineadvocacy.app.data.model.LegalResource
import com.divineadvocacy.app.data.model.ResourceCategory
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.combine

class ResourceRepository private constructor(@Suppress("UNUSED_PARAMETER") context: Context) {

    private val _resources = MutableStateFlow(LegalResource.sampleData)
    val resources: StateFlow<List<LegalResource>> = _resources.asStateFlow()

    private val _searchQuery = MutableStateFlow("")
    val searchQuery: StateFlow<String> = _searchQuery.asStateFlow()

    private val _selectedCategory = MutableStateFlow<ResourceCategory?>(null)
    val selectedCategory: StateFlow<ResourceCategory?> = _selectedCategory.asStateFlow()

    val featuredResources: List<LegalResource>
        get() = _resources.value.filter { it.isFeatured }

    fun filteredResources(query: String, category: ResourceCategory?): List<LegalResource> {
        var result = _resources.value
        if (category != null) result = result.filter { it.category == category }
        if (query.isNotBlank()) {
            val q = query.lowercase()
            result = result.filter { resource ->
                resource.title.lowercase().contains(q) ||
                resource.description.lowercase().contains(q) ||
                resource.tags.any { it.lowercase().contains(q) }
            }
        }
        return result
    }

    fun setSearchQuery(query: String) {
        _searchQuery.value = query
    }

    fun setCategory(category: ResourceCategory?) {
        _selectedCategory.value = category
    }

    companion object {
        private lateinit var instance: ResourceRepository

        fun init(context: Context) {
            instance = ResourceRepository(context.applicationContext)
        }

        fun get(): ResourceRepository = instance
    }
}
