package vn.htv.mobileb2c.models;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.gson.annotations.SerializedName;

public class Drm implements Parcelable {

    @SerializedName("license_server")
    private String licenseServer;

    @SerializedName("custom_data")
    private String customData;

    @SerializedName("url_example")
    private String urlExample;

    @SerializedName("authen_token")
    private String authenToken;

    @SerializedName("drm_type")
    private String drmType;

    @SerializedName("renew_url")
    private String renewUrl;

    @SerializedName("device_id")
    private String deviceId;

    @SerializedName("drm_provider")
    private Integer drmProvider;

    @SerializedName("drm_today_session")
    private String drmSession;

    @SerializedName("drm_today_userid")
    private String drmUserId;

    @SerializedName("drm_today_assetid")
    private String drmAssetid;

    @SerializedName("drm_vendor")
    private Integer drmVendor;

    @SerializedName("ping_server")
    private String pingServer;

    @SerializedName("ping_timeout")
    private Long pingTimeout;

    @SerializedName("ping_operator_id")
    private String pingOperatorId;

    @SerializedName("drm_today_variantid")
    private String variantId;

    @SerializedName("drm_today_message")
    private String errorMessage;

    @SerializedName("vmx_token")
    private String vmxToken;

    @SerializedName("refresh_token")
    private String refreshToken;

    @SerializedName("user_id")
    private String userId;

    @SerializedName("merchant_id")
    private String merchantID;

    @SerializedName("app_id")
    private String appId;

    @SerializedName("token_sigma")
    private String tokenSigma;

    private String linkPlay;
    private Integer drmStatus;

    public String getLicenseServer() {
        return licenseServer;
    }

    public void setLicenseServer(String licenseServer) {
        this.licenseServer = licenseServer;
    }

    public String getCustomData() {
        return customData;
    }

    public void setCustomData(String customData) {
        this.customData = customData;
    }

    public String getUrlExample() {
        return urlExample;
    }

    public void setUrlExample(String urlExample) {
        this.urlExample = urlExample;
    }

    public String getAuthenToken() {
        return authenToken;
    }

    public void setAuthenToken(String authenToken) {
        this.authenToken = authenToken;
    }

    public String getDrmType() {
        return drmType;
    }

    public void setDrmType(String drmType) {
        this.drmType = drmType;
    }

    public String getRenewUrl() {
        return renewUrl;
    }

    public void setRenewUrl(String renewUrl) {
        this.renewUrl = renewUrl;
    }

    public String getDeviceId() {
        return deviceId;
    }

    public void setDeviceId(String deviceId) {
        this.deviceId = deviceId;
    }

    public Integer getDrmProvider() {
        return drmProvider;
    }

    public void setDrmProvider(Integer drmProvider) {
        this.drmProvider = drmProvider;
    }

    public String getDrmSession() {
        return drmSession;
    }

    public void setDrmSession(String drmSession) {
        this.drmSession = drmSession;
    }

    public String getDrmUserId() {
        return drmUserId;
    }

    public void setDrmUserId(String drmUserId) {
        this.drmUserId = drmUserId;
    }

    public String getDrmAssetid() {
        return drmAssetid;
    }

    public void setDrmAssetid(String drmAssetid) {
        this.drmAssetid = drmAssetid;
    }

    public Integer getDrmVendor() {
        return drmVendor;
    }

    public void setDrmVendor(Integer drmVendor) {
        this.drmVendor = drmVendor;
    }

    public String getPingServer() {
        return pingServer;
    }

    public void setPingServer(String pingServer) {
        this.pingServer = pingServer;
    }

    public Long getPingTimeout() {
        return pingTimeout;
    }

    public void setPingTimeout(Long pingTimeout) {
        this.pingTimeout = pingTimeout;
    }

    public String getPingOperatorId() {
        return pingOperatorId;
    }

    public void setPingOperatorId(String pingOperatorId) {
        this.pingOperatorId = pingOperatorId;
    }

    public String getVariantId() {
        return variantId;
    }

    public void setVariantId(String variantId) {
        this.variantId = variantId;
    }

    public String getErrorMessage() {
        return errorMessage;
    }

    public void setErrorMessage(String errorMessage) {
        this.errorMessage = errorMessage;
    }

    public String getVmxToken() {
        return vmxToken;
    }

    public void setVmxToken(String vmxToken) {
        this.vmxToken = vmxToken;
    }

    public String getRefreshToken() {
        return refreshToken;
    }

    public void setRefreshToken(String refreshToken) {
        this.refreshToken = refreshToken;
    }

    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }

    public String getMerchantID() {
        return merchantID;
    }

    public void setMerchantID(String merchantID) {
        this.merchantID = merchantID;
    }

    public String getAppId() {
        return appId;
    }

    public void setAppId(String appId) {
        this.appId = appId;
    }

    public String getTokenSigma() {
        return tokenSigma;
    }

    public void setTokenSigma(String tokenSigma) {
        this.tokenSigma = tokenSigma;
    }

    public String getLinkPlay() {
        return linkPlay;
    }

    public void setLinkPlay(String linkPlay) {
        this.linkPlay = linkPlay;
    }

    public Integer getDrmStatus() {
        return drmStatus;
    }

    public void setDrmStatus(Integer drmStatus) {
        this.drmStatus = drmStatus;
    }

    // Constructor
    public Drm() {
    }

    // Getters and Setters
    // ... (Generate with IDE or manually)

    // Parcelable implementation
    protected Drm(Parcel in) {
        licenseServer = in.readString();
        customData = in.readString();
        urlExample = in.readString();
        authenToken = in.readString();
        drmType = in.readString();
        renewUrl = in.readString();
        deviceId = in.readString();
        if (in.readByte() == 0) {
            drmProvider = null;
        } else {
            drmProvider = in.readInt();
        }
        drmSession = in.readString();
        drmUserId = in.readString();
        drmAssetid = in.readString();
        if (in.readByte() == 0) {
            drmVendor = null;
        } else {
            drmVendor = in.readInt();
        }
        pingServer = in.readString();
        if (in.readByte() == 0) {
            pingTimeout = null;
        } else {
            pingTimeout = in.readLong();
        }
        pingOperatorId = in.readString();
        variantId = in.readString();
        errorMessage = in.readString();
        vmxToken = in.readString();
        refreshToken = in.readString();
        userId = in.readString();
        merchantID = in.readString();
        appId = in.readString();
        tokenSigma = in.readString();
        linkPlay = in.readString();
        if (in.readByte() == 0) {
            drmStatus = null;
        } else {
            drmStatus = in.readInt();
        }
    }

    public static final Creator<Drm> CREATOR = new Creator<Drm>() {
        @Override
        public Drm createFromParcel(Parcel in) {
            return new Drm(in);
        }

        @Override
        public Drm[] newArray(int size) {
            return new Drm[size];
        }
    };

    @Override
    public int describeContents() {
        return 0;
    }

    @Override
    public void writeToParcel(Parcel dest, int flags) {
        dest.writeString(licenseServer);
        dest.writeString(customData);
        dest.writeString(urlExample);
        dest.writeString(authenToken);
        dest.writeString(drmType);
        dest.writeString(renewUrl);
        dest.writeString(deviceId);
        if (drmProvider == null) {
            dest.writeByte((byte) 0);
        } else {
            dest.writeByte((byte) 1);
            dest.writeInt(drmProvider);
        }
        dest.writeString(drmSession);
        dest.writeString(drmUserId);
        dest.writeString(drmAssetid);
        if (drmVendor == null) {
            dest.writeByte((byte) 0);
        } else {
            dest.writeByte((byte) 1);
            dest.writeInt(drmVendor);
        }
        dest.writeString(pingServer);
        if (pingTimeout == null) {
            dest.writeByte((byte) 0);
        } else {
            dest.writeByte((byte) 1);
            dest.writeLong(pingTimeout);
        }
        dest.writeString(pingOperatorId);
        dest.writeString(variantId);
        dest.writeString(errorMessage);
        dest.writeString(vmxToken);
        dest.writeString(refreshToken);
        dest.writeString(userId);
        dest.writeString(merchantID);
        dest.writeString(appId);
        dest.writeString(tokenSigma);
        dest.writeString(linkPlay);
        if (drmStatus == null) {
            dest.writeByte((byte) 0);
        } else {
            dest.writeByte((byte) 1);
            dest.writeInt(drmStatus);
        }
    }
}
