package com.divineadvocacy.app.ui.screens.resources

import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.LazyRow
import androidx.compose.foundation.lazy.items
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.FilterChip
import androidx.compose.material3.LargeTopAppBar
import androidx.compose.material3.Scaffold
import androidx.compose.material3.SearchBar
import androidx.compose.material3.Text
import androidx.compose.material3.TopAppBarDefaults
import androidx.compose.runtime.Composable
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.getValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.input.nestedscroll.nestedScroll
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.lifecycle.viewmodel.compose.viewModel
import com.divineadvocacy.app.data.model.ResourceCategory
import com.divineadvocacy.app.ui.components.FeaturedResourceCard
import com.divineadvocacy.app.ui.components.ResourceRowCard
import com.divineadvocacy.app.ui.components.SectionHeader

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun ResourcesScreen(viewModel: ResourcesViewModel = viewModel()) {
    val searchQuery by viewModel.searchQuery.collectAsState()
    val selectedCategory by viewModel.selectedCategory.collectAsState()
    val filteredResources by viewModel.filteredResources.collectAsState(initial = viewModel.featuredResources)
    val scrollBehavior = TopAppBarDefaults.exitUntilCollapsedScrollBehavior()

    Scaffold(
        modifier = Modifier.nestedScroll(scrollBehavior.nestedScrollConnection),
        topBar = {
            LargeTopAppBar(
                title = { Text("Resources", fontWeight = FontWeight.Bold) },
                scrollBehavior = scrollBehavior
            )
        }
    ) { innerPadding ->
        LazyColumn(
            modifier = Modifier
                .fillMaxSize()
                .padding(innerPadding),
            contentPadding = PaddingValues(bottom = 32.dp),
            verticalArrangement = Arrangement.spacedBy(0.dp)
        ) {
            item {
                SearchBar(
                    query = searchQuery,
                    onQueryChange = { viewModel.searchQuery.value = it },
                    onSearch = {},
                    active = false,
                    onActiveChange = {},
                    placeholder = { Text("Search guides, templates…") },
                    modifier = Modifier
                        .fillMaxWidth()
                        .padding(horizontal = 16.dp, vertical = 8.dp)
                ) {}
            }

            item {
                LazyRow(
                    contentPadding = PaddingValues(horizontal = 16.dp),
                    horizontalArrangement = Arrangement.spacedBy(8.dp)
                ) {
                    item {
                        FilterChip(
                            selected = selectedCategory == null,
                            onClick = { viewModel.setCategory(null) },
                            label = { Text("All") }
                        )
                    }
                    items(ResourceCategory.entries) { cat ->
                        FilterChip(
                            selected = selectedCategory == cat,
                            onClick = { viewModel.setCategory(if (selectedCategory == cat) null else cat) },
                            label = { Text(cat.displayName) }
                        )
                    }
                }
            }

            // Featured section (only when no filter active)
            if (searchQuery.isBlank() && selectedCategory == null && viewModel.featuredResources.isNotEmpty()) {
                item {
                    SectionHeader(title = "Featured", modifier = Modifier.padding(top = 16.dp))
                }
                item {
                    LazyRow(
                        contentPadding = PaddingValues(horizontal = 16.dp, vertical = 12.dp),
                        horizontalArrangement = Arrangement.spacedBy(12.dp)
                    ) {
                        items(viewModel.featuredResources) { resource ->
                            FeaturedResourceCard(resource = resource)
                        }
                    }
                }
            }

            // Grouped by category
            ResourceCategory.entries.forEach { category ->
                val categoryItems = filteredResources.filter { it.category == category }
                if (categoryItems.isNotEmpty()) {
                    item {
                        SectionHeader(
                            title = category.displayName,
                            modifier = Modifier.padding(top = 20.dp, bottom = 4.dp)
                        )
                    }
                    items(categoryItems, key = { it.id }) { resource ->
                        ResourceRowCard(
                            resource = resource,
                            modifier = Modifier.padding(horizontal = 16.dp, vertical = 5.dp)
                        )
                    }
                }
            }
        }
    }
}
