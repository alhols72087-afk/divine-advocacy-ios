package com.divineadvocacy.app.ui.components

import androidx.compose.foundation.background
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.divineadvocacy.app.data.model.CaseStatus
import com.divineadvocacy.app.ui.theme.StatusActive
import com.divineadvocacy.app.ui.theme.StatusClosed
import com.divineadvocacy.app.ui.theme.StatusNew
import com.divineadvocacy.app.ui.theme.StatusPending
import com.divineadvocacy.app.ui.theme.StatusResolved

@Composable
fun StatusBadge(status: CaseStatus, modifier: Modifier = Modifier) {
    val color = statusColor(status)
    Text(
        text = status.displayName,
        fontSize = 11.sp,
        fontWeight = FontWeight.SemiBold,
        color = color,
        modifier = modifier
            .clip(RoundedCornerShape(6.dp))
            .background(color.copy(alpha = 0.12f))
            .padding(horizontal = 10.dp, vertical = 4.dp)
    )
}

fun statusColor(status: CaseStatus): Color = when (status) {
    CaseStatus.NEW -> StatusNew
    CaseStatus.ACTIVE -> StatusActive
    CaseStatus.PENDING -> StatusPending
    CaseStatus.RESOLVED -> StatusResolved
    CaseStatus.CLOSED -> StatusClosed
}
