package vn.htv.mobileb2c.models

import android.os.Parcelable
import com.google.gson.annotations.SerializedName
import kotlinx.parcelize.Parcelize

@Parcelize
data class DrmModel(
    @SerializedName("license_server")
    val licenseServer: String? = null,
    @SerializedName("custom_data")
    val customData: String? = null,
    @SerializedName("url_example")
    val urlExample: String? = null,
    @SerializedName("authen_token")
    val authenToken: String? = null,
    @SerializedName("drm_type")
    val drmType: String? = null,
    @SerializedName("renew_url")
    val renewUrl: String? = null,
    @SerializedName("device_id")
    val deviceId: String? = null,
    @SerializedName("drm_provider")
    val drmProvider: Int? = null,
    @SerializedName("drm_today_session")
    val drmSession: String? = null,
    @SerializedName("drm_today_userid")
    val drmUserId: String? = null,
    @SerializedName("drm_today_assetid")
    val drmAssetid: String? = null,
    @SerializedName("drm_vendor")
    val drmVendor: Int? = null,
    @SerializedName("ping_server")
    val pingServer: String? = null,
    @SerializedName("ping_timeout")
    val pingTimeout: Long? = null,
    @SerializedName("ping_operator_id")
    val pingOperatorId: String? = null,
    @SerializedName("drm_today_variantid")
    val variantId: String? = null,
    @SerializedName("drm_today_message")
    val errorMessage: String? = null,
    @SerializedName("vmx_token")
    val vmxToken: String? = null,
    @SerializedName("refresh_token")
    var refreshToken: String? = null,
    @SerializedName("user_id")
    var userId: String? = null,
    @SerializedName("merchant_id")
    var merchantID: String? = null,
    @SerializedName("app_id")
    var appId: String? = null,
    @SerializedName("token_sigma")
    var tokenSigma: String? = null,
    var linkPlay: String? = null,
    var drmStatus: Int? = null
) : Parcelable