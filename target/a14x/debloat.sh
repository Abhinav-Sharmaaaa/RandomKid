# Galaxy A14 5G has an LCD panel: no Always On Display service
SYSTEM_DEBLOAT+="
system/priv-app/AODService_v80
system/etc/permissions/com.samsung.feature.aodservice_v10.xml
system/etc/permissions/privapp-permissions-com.samsung.android.app.aodservice.xml
"