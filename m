Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B121606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CWHi98+i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hmaIf5yB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xayOx-0000yh-TR; Tue, 08 Dec 2026 11:50:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deepika.singh@oss.qualcomm.com>)
 id 1xaxld-0005EG-4J
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 11:10:13 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deepika.singh@oss.qualcomm.com>)
 id 1xaxla-00027k-QD
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 11:10:12 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8FiXtr3171456
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 16:10:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=uWiloIszo6i
 FtqtA8FNIs2ABmsfF7rtwtKkrEx6pPY4=; b=CWHi98+iKibpPz7yY1dAfL3zEKP
 2b73jfkN/dckGCrI8C+FTmkaXwKRaZxnTAiQgoe28N2bre+HP6UTgwHEZEzHL6xx
 Q9wKa6Nr8NH2y0jWBSDRvbkC1frKHOJ99Gc99o8ge3CiY7jtT4+7Gdq8SuvW7IxR
 ERNCrnlCZ7wsopRVdwQMM9swlagCf90+NCpZduPw6m1Ve3jYXsSpQ+8EkMPmdobS
 /PqPCdT814gDWF672jydF80ToT+n1YWrt65UKS0KlzMJoEeymIttlAl9FMMdmbzl
 jAMqzmAu7q7HmgY2dsQerT/kh0w3b8OhTX/LyALmVVEPp1cbXrjDZjFbuVg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hcuvmp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 16:10:09 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b84b20cb30so1062320a91.0
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 08:10:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796746208; x=1797351008; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uWiloIszo6iFtqtA8FNIs2ABmsfF7rtwtKkrEx6pPY4=;
 b=hmaIf5yB+Nt+DjCG1RhOYyUYXlfCUjYUNFp7uJX4s20T08rYAAklH7ngJtIXnifc8q
 xooQIQF0XQQFf714BkH7AUc4zHhqTno0F8PUX4kQ81AyGt5UoH8kiQ/JCmANkfn0mBeF
 agWb6ddWe+VwbCcqB5q/SewDs+f4Ztp/Zk4hbw+kT0jSkdKzB/wCREJquCqLpjdBwKGq
 6neNdQ/5OdijGu4pB7xl1UiMuqzDTuGzQ4Tu1bM6oZKcAL5n4kyMLWjOv8dIVkt/3b2m
 EoLS11kp84Z11zxUztvo7Qag4BdRFF03KAemxPEvJpnBQyGAZ0h/V/ff5+fDvj2uHEM9
 ciyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796746208; x=1797351008;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=uWiloIszo6iFtqtA8FNIs2ABmsfF7rtwtKkrEx6pPY4=;
 b=1a/91tbfXbq6YbRazGChGAbGhON/oCM3+e2b3XG+6imnRY880b1DIBThadOEuyGfnG
 PbCAbGu1KSewugrkvkiZEyFLhJNAAyaHzsoEGaC/wwLq1q4vRA5VRVvwHXdel9HRhSC2
 H1Esc79cMF9IyzkaQmiCwe2aSV6lOCViYYCd1Sm9cVyy399qksqait70MPHV54iSSzTM
 3jpoWL9YGw4Au9SwvWGiq7yWQayD/d0GX0zK7s0lFVzBZfQVl3zOqLWLHYU9dTGdLyoU
 12N5hpo8PhQ/SD0TIL/YhqrWy0zWnYebL5NTTdcz75nLXB2hin+lTn8nsorxrbOjswA4
 6Q6w==
X-Forwarded-Encrypted: i=1;
 AL+hErFmQdKPiteBMjdyPwP1DhdDlRkOCXbIA4qof70CQhNPcz3yiZTJIafryopkB4C7/MTsvaRb8bUEHA1M@nongnu.org
X-Gm-Message-State: AB4q+uEgK3nu0BxEqdznxcbkPWtzE912UoHnmiBD1HIhTUWB+QrGe/7I
 AvqevhtmXkX6OubPi2o9+M+KwxPrxhblYeFODG6xzArX3jV/Yal9y90mflqVqkZzredtMiJd2wH
 pQSuTpcp+CS26CzN2sRdmjfUN+Z7LWOBaUYQtZQQrGxvoMJN3/5g7FbYwaSAO7OzK5Q==
X-Gm-Gg: AZFdTZdO/D5MV5O8CBZkv62adZ/1JistUtHxJSY0RAgetIUhBBl242fn0q95gEgOfhs
 W9Zz9KJPnYFj69lTz+BhVDzgQHgP0b0zKdI4oQQyHUhckqdB37IduWOFcM+lCPzQ7t9IHABGHci
 nuce98trdXW3At79UaoEhpcAdnh+1mG+X+ReF4YpOvA0j3mWkHzAsDJWJHAm/Jik/K0mNc/YN5R
 LkVjv2lgKbgPbZWFdMuln5uzpUAhCN6PnXP6JaAhyGT8orNilUUJ0jMkmYsKkjZefGECdk2svOd
 WUkz5COFwqSZ9+1Q2uNB/cI1LFedHedST7J4h3hhHPura/p2kFpDP47v7zzZNgz9B5HXaHKxnqC
 5M3l2K4P5bbXWethziVyfyPZmnQt5aY3jlddsuzwoXykdb176+s3cayYJdK9qsgBz13C/FsixjX
 xF
X-Received: by 2002:a17:90b:3b8d:b0:3b5:35eb:5e88 with SMTP id
 98e67ed59e1d1-3b86f39c590mr3523a91.27.1796746208121; 
 Tue, 08 Dec 2026 08:10:08 -0800 (PST)
X-Received: by 2002:a17:90b:3b8d:b0:3b5:35eb:5e88 with SMTP id
 98e67ed59e1d1-3b86f39c590mr3469a91.27.1796746207436; 
 Tue, 08 Dec 2026 08:10:07 -0800 (PST)
Received: from hu-dsi-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b84bcfca72sm5065085a91.4.2026.12.08.08.10.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 08:10:07 -0800 (PST)
From: Deepika Singh <deepika.singh@oss.qualcomm.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
 Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
 bkumar@qti.qualcomm.com, chennak@qti.qualcomm.com, qemu-devel@nongnu.org
Subject: [PATCH RFC 1/2] virtio-gpu: Allow DRM native contexts without EGL
Date: Tue,  8 Dec 2026 21:39:57 +0530
Message-ID: <20261208160958.1167458-2-deepika.singh@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208160958.1167458-1-deepika.singh@oss.qualcomm.com>
References: <20261208160958.1167458-1-deepika.singh@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b182be1 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=yg-drOgixb10Ox3Tl80A:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: _CzJGbTArWWFb2WnMQKd0hM4FEZafHrZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NiBTYWx0ZWRfX3+JJXp2liUFE
 T3ekdgUhC/iWZqwZSbhQVc3mrTUao4sgHUK330zDyfQ13vJSDPFhlKv2d58Jl2FfmK/PSRResS3
 HCDHDlbSaw/lu4GnJZF545JbypwHL0AkOCDcfLpW68wJckrrvWlHUbJyL4sf/lDoQdzTYC/1tho
 l0A/oMoUUv2GBCJjE2FmH5Jd4jVTiglg7D+vFt2/dtcac/5SbAzm/2Zxo3XRaWvIj5BJj1bfMsS
 otu+qIPn7GZpurU4mRKL1640lVH2yUeL/ByVDcjTUpSCQnbSuDG7+Env9dIFMMzLPzz0iq3jwE/
 bnD+szLoDz8hsJ211CEy+5vwkWEzBat8PKAs5DVYYVJSSnRmJAxIBTbWhol0OEbjrps+mGbcOBV
 C/JKzrPzOje/3tablhzLFvMg0yr0IQxJ60ICQmvZpEX3LbSJw0UDF3jN576G78IjKNC/eaURWYU
 XnmecgaJe6KovQcxQiA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NiBTYWx0ZWRfX0MfZ9RNjJMB8
 cQR38tdkGMdrss50A24LxchbZLAZO7gtFDnACy+on7Rp4iiCVUMVMki8NLM6dizhW/F4m5y2SoE
 rsn/kzyO8dBw+u7eBsy8GOs7QbkWJuA=
X-Proofpoint-GUID: _CzJGbTArWWFb2WnMQKd0hM4FEZafHrZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1011 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080056
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=deepika.singh@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 08 Dec 2026 11:50:42 -0500
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DRM native contexts allow guest userspace drivers to communicate
with host DRM devices through virtio-gpu without requiring
host-side OpenGL rendering.

However, virtio_gpu_virgl_init() currently has two dependencies
that prevent DRM native contexts from initializing without an
EGL display.

First, async-fence callbacks are registered only when an EGL
display is available. Virglrenderer requires async-fence support
for DRM native contexts, although these callbacks do not depend
on EGL.

Second, virglrenderer initializes the VirGL OpenGL backend even
when only DRM native-context support is needed. Without a usable
GL context, this initialization can fail and prevent the DRM
renderer from initializing.

Register async-fence callbacks independently of EGL and set
VIRGL_RENDERER_NO_VIRGL when DRM native contexts are requested
without an EGL display. This skips initialization of the unused
VirGL OpenGL backend while retaining DRM renderer support.

The EGL-enabled initialization path remains unchanged.

This is part of enabling DRM native contexts on hosts without
an EGL display. The virtio-gpu-gl device realization requirement
is addressed separately.

Signed-off-by: Deepika Singh <deepika.singh@oss.qualcomm.com>
---
 hw/display/virtio-gpu-virgl.c | 36 +++++++++++++++++++----------------
 1 file changed, 20 insertions(+), 16 deletions(-)

diff --git a/hw/display/virtio-gpu-virgl.c b/hw/display/virtio-gpu-virgl.c
index f71f287d94..5539676ed7 100644
--- a/hw/display/virtio-gpu-virgl.c
+++ b/hw/display/virtio-gpu-virgl.c
@@ -1478,14 +1478,18 @@ static int virtio_gpu_virgl_init(VirtIOGPU *g)
     if (qemu_egl_display) {
         virtio_gpu_3d_cbs.version = 4;
         virtio_gpu_3d_cbs.get_egl_display = virgl_get_egl_display;
-#if VIRGL_CHECK_VERSION(1, 1, 2)
-        virtio_gpu_3d_cbs.write_fence         = virgl_write_async_fence;
-        virtio_gpu_3d_cbs.write_context_fence = virgl_write_async_context_fence;
-        flags |= VIRGL_RENDERER_ASYNC_FENCE_CB;
-        flags |= VIRGL_RENDERER_THREAD_SYNC;
-#endif
     }
 #endif
+#if VIRGL_CHECK_VERSION(1, 1, 2)
+    /*
+     * DRM native contexts require async-fence callbacks, which
+     * do not depend on EGL.
+     */
+    virtio_gpu_3d_cbs.write_fence         = virgl_write_async_fence;
+    virtio_gpu_3d_cbs.write_context_fence = virgl_write_async_context_fence;
+    flags |= VIRGL_RENDERER_ASYNC_FENCE_CB;
+    flags |= VIRGL_RENDERER_THREAD_SYNC;
+#endif
 #ifdef VIRGL_RENDERER_D3D11_SHARE_TEXTURE
     if (qemu_egl_angle_d3d) {
         flags |= VIRGL_RENDERER_D3D11_SHARE_TEXTURE;
@@ -1500,19 +1504,19 @@ static int virtio_gpu_virgl_init(VirtIOGPU *g)
 
         if (!(flags & VIRGL_RENDERER_ASYNC_FENCE_CB)) {
             /*
-             * Virglrenderer skips enabling DRM context support without
-             * enabled async-fence feature. VirtIO-GPU will initialize
-             * successfully, but DRM context won't be available in guest.
-             *
-             * For vrend async-fencing can be enabled only if EGL display
-             * is used. Vrend can't be disabled in QEMU, hence DRM implicitly
-             * requires EGL too.
-             *
-             * Async-fence was bugged in virglrenderer versions <= 1.1.1.
+             * DRM native contexts require async-fence support.
              */
-            error_report("drm requires egl display and virglrenderer >= 1.2.0");
+            error_report("drm requires virglrenderer >= 1.2.0");
             return -EINVAL;
         }
+
+        /*
+         * DRM native contexts do not require OpenGL. Skip the VirGL
+         * renderer when no EGL display is available.
+         */
+        if (!qemu_egl_display) {
+            flags |= VIRGL_RENDERER_NO_VIRGL;
+        }
     }
 #endif
 
-- 
2.43.0


