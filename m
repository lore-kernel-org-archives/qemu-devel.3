Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52F38606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:52:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NZC2o1+r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YFA6Sbsf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xayOx-0000yb-F4; Tue, 08 Dec 2026 11:50:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deepika.singh@oss.qualcomm.com>)
 id 1xaxlb-0005Dr-MK
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 11:10:12 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deepika.singh@oss.qualcomm.com>)
 id 1xaxlZ-0001nH-9s
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 11:10:11 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8FiXjK3171448
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 16:10:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=GBjN4fj8CIyk8mA3Ug3M3jRcwlvyOakYpsP
 hlRqYJAo=; b=NZC2o1+rIM37G0rGmuLdih/4d6KGtsgAQa9FkLUA2o8nahkhjTV
 FBeE5TEEPV3mffN2NhdxcPEp3UvFQ8wLf6gk235f0sQhCD8blnUgS26nA8aJWKAA
 Iz9HPHhtGCKzcYNasZK0u94P1vSTVlEuyU33DOWT98W3NLO4wPkOv7X/Z0ng9Bx+
 teQiepPnrCR3iuf6iiq6oagg7UM0a5daoD8VG0cGpj1zQ2DOxXWCBquzxkU6PQIL
 ZiwBZVkJA/4x9TFKXi/F1UZVJAA3/vBxLGJEdFxq9k5w2Y4hpRzZgXKnjWVutAk5
 ePPE7TLCvk+LyfWSsMbeLaGFxcrUmz6PUcw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hcuvmb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 16:10:05 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b626b43b1dso1141146a91.0
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 08:10:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796746204; x=1797351004; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=GBjN4fj8CIyk8mA3Ug3M3jRcwlvyOakYpsPhlRqYJAo=;
 b=YFA6SbsfxJajkPOTNCQMm3JOVATxUS7QN7MIT8oyVtOdu5kKkt4Dizo6OPNGj9IRKd
 bKkpKDoNj6g5bd0on+1TS2EINBDWOVbvZ3X1kxms2IO5qu6ciupn2YR7yOuwQyECwyj3
 d6mtfItZScXS+3NbRZJrePq+vhPn8Q4WM1REYKvt5Gf706BNPHUnW9bs5YsF7ytJe8vi
 UzCtdP2Q3AsdinR4bU28IAgDx/ornQusxatbrpIL5Us6AUSP8cQuQ5E0YJrRSK1pdipg
 R9EU1Yu0fkhfaKder0RJVLN5ob703/NgE98Z4cB4mR3LkL49FA3LMg96pr258Mexdbp6
 JRoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796746204; x=1797351004;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GBjN4fj8CIyk8mA3Ug3M3jRcwlvyOakYpsPhlRqYJAo=;
 b=LVd/llVGICrI3rfP3eKusH2C+WWg+15LRoF9DlP1qqjWf2VjpRO0cbi4sRD1AnjBPI
 gk7r8MWfXc7c7c4SqSVtipnjlZZA94ePO6twG21fD/j3cvdPJQOiITVujKgx/xfaF5ze
 pa4APnkbf6CzHxBc+FqBuKLa6fOcELYy0SkL36wJ+7O2B5nhI1wWqz3R3YbNnocsyZQV
 a4LUc2FSZ+TxvKv9r22s+f2N252CGF1VE2R2zxPt2/gAFEYqTwx9pDDbuBkw892DLcxE
 DiVowGnhiqs5u/a2MAFTmTmKa8oYLl9IFG0XLBakdFMj9YN+Wy5ze2YgOwg+XBgawGJa
 9N7Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGAqryuBPZuYouYZfxFqwErBJ73+b4bQPHFZz4gMffIRrpCRfvSojELEUIfCwThiuO+zB5d/IZ39sSI@nongnu.org
X-Gm-Message-State: AB4q+uED8PmlzrbEHKGTJp0mG/gsJeZjUNWRoRy0gBVw1+ns0hw4Fzun
 63+tv5576oug4IdMryL6H4BnuMUSlGXGy9dXZq/Ng6rbEBMpcqX8iycr8k9jccdAv/td3hARIMe
 YFoH5JDIEujTm5cMLhgvFRF6IOoXoSFJXRiULpKND4PoJoqj3bxSZnWpJNQ==
X-Gm-Gg: AZFdTZeZ0d8/4YONG33ZBYQsYgyYTn+5LX5Vze9ivOenkWH3fw0QiqFGbEpWBcbgrZ3
 eJwBGC25c53IaSlC8hk+9afqtJ90kYxcT2cuDJM/aEwa/QGj+NYJVsn1Gg9PhHUnkzK3WswKRid
 eHblWYXid18K2mWdd9sOF9MoSFVIiGtKZCfrSIbHTEmExPzuJjg+6b2WHTmngBsUjJ3I5K6vVKZ
 5p4mPWbedXeakSUu0hgm3SWwbPXK+3HuuTAGzyMpKUrr69YeeOGGEmfHxxO6bzlUGMckrdlYgbL
 mo+mxBqiaTrRSdI8CNNfCitXS+KlYNLGVHS6cuzB05Q2ieWwHlJKdfif2NXJWxQYTXgHsTaNToG
 teLgOCnFKDoAi8SzFlwbWZFU7oTGRN5aGL5B+01mgdBlAaIshsSWXXyKw7lvtohvIzkARki2j8Q
 iU
X-Received: by 2002:a17:90a:d890:b0:3b3:b414:9aaf with SMTP id
 98e67ed59e1d1-3b86f372566mr7330a91.27.1796746204336; 
 Tue, 08 Dec 2026 08:10:04 -0800 (PST)
X-Received: by 2002:a17:90a:d890:b0:3b3:b414:9aaf with SMTP id
 98e67ed59e1d1-3b86f372566mr7291a91.27.1796746203778; 
 Tue, 08 Dec 2026 08:10:03 -0800 (PST)
Received: from hu-dsi-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b84bcfca72sm5065085a91.4.2026.12.08.08.10.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 08:10:03 -0800 (PST)
From: Deepika Singh <deepika.singh@oss.qualcomm.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
 Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
 bkumar@qti.qualcomm.com, chennak@qti.qualcomm.com, qemu-devel@nongnu.org
Subject: [PATCH RFC 0/2] virtio-gpu: Support DRM native contexts without EGL
Date: Tue,  8 Dec 2026 21:39:56 +0530
Message-ID: <20261208160958.1167458-1-deepika.singh@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b182bdd cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=pWw4oXVTZCGjp9nm_2EA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: yPRtUd6E0yjvjnuxkGhvq8UlnIrYsNx4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NiBTYWx0ZWRfXw1BP2ScHevv1
 ZMOQZSYCRAHednOd9b+MiQ3PBaGTplftS4XctlhYI6+NPqZhGAaU+tBaruvC8DA06Qu1srLiHEB
 LfoLcpZxY+j28IFq22Pf9hiGLkbkEKsJnkr+qLT1tqW+P5bh3VI2AZq3ao29XyO/2ZOlxd89m2q
 fkqWuJlL8K17csAvYJRFR7acs3+0Ikr9DAUOfli21T0GeClu3ah5wwuvzURO0Ds5EaebfW+fZtJ
 GBQPUetIeDFSFdxMCIzeKERZdHfwW3b8pajcYrHa0eOACrKQWFQhTSu0C1EzRpbp2uQ+y3YrTZE
 Hd6pa8GAF9dtMYu/IMn/hwrwJ41lBz6RQX120I02+xE+LuUEdYUmHqqvhfsqDGuXtI9ygko8+16
 QhpR31kPGdETjXIa63Y3bnHWMHbRcJeS3B02Juy+0gKOQM7gWKABz5F5nMu9JxopkB57iwIeyrc
 UCFEiZXUw6UjgDssMuA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NiBTYWx0ZWRfX33nUkQHoYFlJ
 XG6X5e82WQgRuKYIJBJu2mcRATU2EtPRflBWFoNwBm3P0M1JFz2D9NsKjQatSicMOXcwjhFwAe9
 3tgmr5myNzJUic3rzG5tMSTNMkN3HbU=
X-Proofpoint-GUID: yPRtUd6E0yjvjnuxkGhvq8UlnIrYsNx4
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

This RFC is motivated by the ongoing upstream development of the
Qualcomm DSP Accelerator (QDA) DRM accel driver:

https://lore.kernel.org/all/20261102-v4-v4-0-88f2f24a5f0b@qti.qualcomm.com/

The goal is to enable QDA virtualization through virtio-gpu DRM
native contexts, allowing guest workloads to access the host DSP
accelerator.

Since QDA uses the DRM accel subsystem, this approach explores
reusing virtio-gpu DRM native contexts (VIRTIO_GPU_CAPSET_DRM)
with a QDA-specific backend in virglrenderer, leveraging the
existing virtio-gpu, QEMU and virglrenderer infrastructure
rather than introducing a new virtio device.

QDA is a non-graphics accelerator with no GPU render node or
dependency on GL/EGL. It is expected to operate on hosts without
an EGL display. However, the current virtio-gpu initialization
path has an implicit EGL dependency that prevents DRM native
contexts from initializing in such environments.

This series addresses these dependencies:

  1. Enables async-fence callbacks independently of EGL and
     skips initialization of the unused VirGL OpenGL backend
     when no EGL display is available, allowing the DRM
     native-context backend to initialize independently.

  2. Relaxes the virtio-gpu-gl device realization requirement
     to allow DRM native contexts without an EGL display.

The existing EGL-enabled initialization path is preserved.

This RFC seeks feedback on supporting EGL-less DRM native
contexts through the existing virtio-gpu-gl infrastructure
as a foundation for QDA virtualization.

Thanks,
Deepika

Deepika Singh (2):
  virtio-gpu: Allow DRM native contexts without EGL
  virtio-gpu: Allow DRM native contexts without GL display

 hw/display/virtio-gpu-gl.c    |  5 ++++-
 hw/display/virtio-gpu-virgl.c | 36 ++++++++++++++++++++----------------
 2 files changed, 24 insertions(+), 17 deletions(-)

base-commit: 1774f2209b91274da1b83294a08ae1ab08995cd6

