package vn.htv.mobileb2c.utils;

import static androidx.media3.common.util.Assertions.checkNotNull;
import static androidx.media3.exoplayer.drm.DefaultDrmSessionManager.MODE_PLAYBACK;

import androidx.annotation.GuardedBy;
import androidx.annotation.NonNull;
import androidx.annotation.Nullable;
import androidx.annotation.RequiresApi;
import androidx.media3.common.MediaItem;
import androidx.media3.common.util.UnstableApi;
import androidx.media3.common.util.Util;
import androidx.media3.datasource.DefaultHttpDataSource;
import androidx.media3.datasource.HttpDataSource;
import androidx.media3.exoplayer.drm.DefaultDrmSessionManager;
import androidx.media3.exoplayer.drm.DrmSessionManager;
import androidx.media3.exoplayer.drm.DrmSessionManagerProvider;
import androidx.media3.exoplayer.drm.FrameworkMediaDrm;
import androidx.media3.exoplayer.drm.HttpMediaDrmCallback;

import com.google.common.primitives.Ints;
import vn.htv.mobileb2c.models.Drm;

import android.annotation.SuppressLint;

@UnstableApi
public class DrmTodaySessionManagerProvider implements DrmSessionManagerProvider {
    private final Object lock;

    @GuardedBy("lock")
    private MediaItem.DrmConfiguration drmConfiguration;

    @GuardedBy("lock")
    DrmSessionManager manager;

    @Nullable
    private HttpDataSource.Factory drmHttpDataSourceFactory;
    @Nullable
    private String userAgent;

    private Drm drmModel;

    public DrmTodaySessionManagerProvider(Drm drmModel) {
        lock = new Object();
        this.drmModel = drmModel;
    }

    /**
     * Sets the {@link HttpDataSource.Factory} to be used for creating {@link HttpMediaDrmCallback
     * HttpMediaDrmCallbacks} which executes key and provisioning requests over HTTP. If {@code null}
     * is passed the {@link DrmTodaySessionManagerProvider} is used.
     *
     * @param drmHttpDataSourceFactory The HTTP data source factory or {@code null} to use {@link
     *                                 DrmTodaySessionManagerProvider}.
     */
    public void setDrmHttpDataSourceFactory(
            @Nullable HttpDataSource.Factory drmHttpDataSourceFactory) {
        this.drmHttpDataSourceFactory = drmHttpDataSourceFactory;
    }

    /**
     * Sets the optional user agent to be used for DRM requests.
     *
     * <p>In case a factory has been set by {@link
     * #setDrmHttpDataSourceFactory(HttpDataSource.Factory)}, this user agent is ignored.
     *
     * @param userAgent The user agent to be used for DRM requests.
     */
    public void setDrmUserAgent(@Nullable String userAgent) {
        this.userAgent = userAgent;
    }

    @NonNull
    @Override
    public DrmSessionManager get(MediaItem mediaItem) {
        checkNotNull(mediaItem.playbackProperties);
        @Nullable
        MediaItem.DrmConfiguration drmConfiguration = mediaItem.playbackProperties.drmConfiguration;
        if (drmConfiguration == null || Util.SDK_INT < 18) {
            return DrmSessionManager.DRM_UNSUPPORTED;
        }

        synchronized (lock) {
            if (!Util.areEqual(drmConfiguration, this.drmConfiguration)) {
                this.drmConfiguration = drmConfiguration;
                this.manager = createManager(drmConfiguration);
            }
            return checkNotNull(this.manager);
        }
    }

    @SuppressLint("WrongConstant")
    @RequiresApi(18)
    private DrmSessionManager createManager(MediaItem.DrmConfiguration drmConfiguration) {
        HttpDataSource.Factory dataSourceFactory =
                drmHttpDataSourceFactory != null
                        ? drmHttpDataSourceFactory
                        : new DefaultHttpDataSource.Factory().setUserAgent(userAgent);
        DrmtodayCallback httpDrmCallback = new DrmtodayCallback(dataSourceFactory);
        httpDrmCallback.configure(drmModel.getLicenseServer(), "qnet", drmModel.getDrmUserId(), drmModel.getDrmSession(), null, drmModel.getDrmAssetid(), drmModel.getVariantId());
        DefaultDrmSessionManager drmSessionManager =
                new DefaultDrmSessionManager.Builder()
                        .setUuidAndExoMediaDrmProvider(
                                drmConfiguration.uuid, FrameworkMediaDrm.DEFAULT_PROVIDER)
                        .setMultiSession(drmConfiguration.multiSession)
                        .setPlayClearSamplesWithoutKeys(drmConfiguration.playClearContentWithoutKey)
                        .setUseDrmSessionsForClearContent(Ints.toArray(drmConfiguration.sessionForClearTypes))
                        .build(httpDrmCallback);
        drmSessionManager.setMode(MODE_PLAYBACK, drmConfiguration.getKeySetId());
        return drmSessionManager;
    }
}
