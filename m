Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6446A606A682
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:51:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f2E/IGug;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ACrWiGJg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xayOq-0000wb-Eo; Tue, 08 Dec 2026 11:50:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deepika.singh@oss.qualcomm.com>)
 id 1xaxlf-0005Ep-Uc
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 11:10:16 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deepika.singh@oss.qualcomm.com>)
 id 1xaxld-0002Ns-Vz
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 11:10:15 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8FiQeV2628585
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 16:10:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=tQ2pSsUJqGY
 vmCw1pBRADPNGR770HmfDw+yb4oyY/Cg=; b=f2E/IGugGzhxyndT7GF4ma4Xr2Y
 sZgREu6Kqy68MzY8p4DmyhT9ILWQCJumYVO+T4iEII7/boxjauPuaB7C2v1LleDZ
 TReqAui9OZViz9WzPoohFio7A3MYZF83yMrAhJeHdDkKx0AZvItaQVFPOOCozk9e
 m/Dzw7roM+YDIGYgRkXSqlzswIZBs5kD+u9bPtdhvz6Pj5A9hWX6L7ij/QCgOODl
 gwanFD0vRp4ygyY0lLrTCrqScBETQlL2EPHqmY/QdP9Lu5fE8/344co+KHhsNnH0
 wWhrBa8lGEd4EgXrHe+J3Nd7O7vCi3iFDemosUgWB6J0sWPnanTNL93NIlQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jebeaack9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 16:10:12 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b41e8c1ac0so7098422a91.2
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 08:10:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796746211; x=1797351011; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tQ2pSsUJqGYvmCw1pBRADPNGR770HmfDw+yb4oyY/Cg=;
 b=ACrWiGJgv4okwJbJNE6CfKEiJhtMqsZ6HibrhXOvBnAH1DBsnEYKPbpghYt7xkYmsV
 Q4DOgMwe9J4ns8/FfMxMDt2XzkuUd2gqp2BDCHiH5yzY+2QhKKW5qpTOe9FtC+qyDjlu
 vMDJHj4lXOHfSSkoxFYuGGvOgW//tBoewR4gJ8m3r3GAMCA7Z17NTbeMrNMcA42lEihR
 uMvAYVHzhlEirOZgRpUM3XctIOIeuw8GtTWjnMzOECpwFEGqPl8k3vh0o/cXEto1lhZf
 77WX3uxBy6zUVUPMnXup6ZLf+7n2Hbm5aDAxlG9HFavXCI+CBJVaEY659TWtCUEUg/j0
 lzHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796746211; x=1797351011;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=tQ2pSsUJqGYvmCw1pBRADPNGR770HmfDw+yb4oyY/Cg=;
 b=PHmyc6ZHPxhcbccuEWhhu7sWUAeueGUSRHcTiGrLGa9NRwBPj+e0FVroiJTp6Zn+Pz
 VgA2rUbKJfJ4OBlfbiQdfXRY/3KeO2ydWncxVm85L/yE+DeCPTj2KtaoncsXVs43uLwq
 8hMyqs/VNvrjQK9rTUvMSv7qnZhsRIioOeMP9+i/t9zC4mOcZz91PqftRZaqDglOCE3B
 +t4NnDHZS5S1Uo9IpeDI2ZUeoHIBXpUZIY/CX57ovqUnjkai7tQT1nkJw7tREz7w1S4+
 rRRczcvl2oKJ1ThEzwbvUdKGzafzlIl0yvPhwGfh5m8y6+8TVcFkAetNyj1KMzEBRMpH
 qw0A==
X-Forwarded-Encrypted: i=1;
 AL+hErHHVJhq+Twq+frRcYNCIbWbgOlVeRXWoBZkocpXzNpWD07BFaAdMaWj9V+Lmy5tDvIAXtyKvdldlpDl@nongnu.org
X-Gm-Message-State: AB4q+uH8P5TqJPlckZga8Ff5cXzXqMvgVnfLbzx7hmjhiaOyZaOMJFON
 em3bY4plZlAGXGR2yQZC+ayHjRs/NDVrd+GnoWfO0Z30uGSxXPklt1g1cvXMbQPZwRc7Wdr3umQ
 EqYIc/C3RDo4S9Icaqc6U1WjGjKqgQztL8ezHeyUSqReHnLKlcs/MeG01Ww==
X-Gm-Gg: AZFdTZeorTIC/EjDehB0sQoZD0PTZyyIMlBe3Q7zQP8NiObjZqxTONoT1prEhFKjHht
 RmNqwru9VtWD8OslBDA5ZQKHUtEeYDE2Ly3A+fxStA3AGSld+ZeYG/dH9bqCn41vgoeX65/eTaD
 CbsKetVb8kB5tsuXdVX0bz4cyu59UCiI2hnwzmlzg77qkfRHUlNY03d+cjj45fvtFu1dFBBYA2P
 M3B4897omzR/6FAAyBAhv2T3BsXnjhdivV637HyfN1dJd/5Jcetu4EPDefQA3OzJQdIgJMQmT3J
 puiGgMhcSAdn7Gb5EqL1M04awmee4Ulq6OTPnc9dce527+cJn3RXa5oQVUi9X5l7mFSqETkZvNJ
 heIlpuG++CX1pxLHYDcPpfVxjaonw7SKipeu7mOcJM/nixU/nRzavQY8tqPpRxM75W/+BbYxADw
 vo
X-Received: by 2002:a17:90b:3905:b0:3b7:e593:a377 with SMTP id
 98e67ed59e1d1-3b86f38cab4mr5247a91.28.1796746211434; 
 Tue, 08 Dec 2026 08:10:11 -0800 (PST)
X-Received: by 2002:a17:90b:3905:b0:3b7:e593:a377 with SMTP id
 98e67ed59e1d1-3b86f38cab4mr5228a91.28.1796746210986; 
 Tue, 08 Dec 2026 08:10:10 -0800 (PST)
Received: from hu-dsi-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b84bcfca72sm5065085a91.4.2026.12.08.08.10.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 08:10:10 -0800 (PST)
From: Deepika Singh <deepika.singh@oss.qualcomm.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
 Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
 bkumar@qti.qualcomm.com, chennak@qti.qualcomm.com, qemu-devel@nongnu.org
Subject: [PATCH RFC 2/2] virtio-gpu: Allow DRM native contexts without GL
 display
Date: Tue,  8 Dec 2026 21:39:58 +0530
Message-ID: <20261208160958.1167458-3-deepika.singh@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208160958.1167458-1-deepika.singh@oss.qualcomm.com>
References: <20261208160958.1167458-1-deepika.singh@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NiBTYWx0ZWRfX1GjxL51TB+WI
 3kZtQPhKWsSrrb6fuOHZMatmo2HkYu8IgFZmWc4ZZ8auKdRKze68PKhzTd1K+dF4mOR4A/7W5tw
 Ds8HRKbXu87Z4fjcaob7ZS+QJeF3ZiasqMk752t+3mLTxP/bvTHjHdqcAGzjHlzjTA/DVPMn+0o
 Pz9MwrL0eodOnT3+VhZQ7As8JtKF3yEJ+iYw7C59sx3pkdGjaSjwMF0ok3OICdAGIvl0HPOkAly
 qfEBzPOGeEqXw7zkYWgt1Fzk1MBVcd0IaB0oReYV8JO8OgaM2qFL06nxUKGqlBg9emRtC2koLgX
 bajFm+CFJiHxuUZCb3UaJgwVLp5kpg2Hj+k4nPhilxY8SpnHXy7AgeE6oSlIAbV4OG21n1605hk
 YRv58M3VC9sn19sYNimcBWeK56m9sNEIzC7DNYKkQklVDmDvxmxcek3NC8J7U0k2e5yRoKVJ+1X
 dUShwub0H3xy8kUQWFw==
X-Authority-Analysis: v=2.4 cv=UePE26SN c=1 sm=1 tr=0 ts=6b182be4 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=n5LkjruLs9PTb7KNl2QA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NiBTYWx0ZWRfX6Vgw1fmI47C2
 yBGliD+w6w2S6KUAkg9cD60jncGwvXXNUVTleq2+KMmE1KpGGa9epvfUKKYzf7Dq6/2nK+o3wxB
 Tt+GpvEHkJsUiWBT3HID0SWXXPhAwfg=
X-Proofpoint-ORIG-GUID: w12n8YKCHU0iKREMhuMazddkM_nsSi1F
X-Proofpoint-GUID: w12n8YKCHU0iKREMhuMazddkM_nsSi1F
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 priorityscore=1501 phishscore=0 impostorscore=0 suspectscore=0 clxscore=1011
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

virtio_gpu_gl_device_realize() currently requires an OpenGL-enabled
display backend, regardless of which native-context backend is
requested.

DRM native contexts do not inherently require host-side OpenGL
rendering. This requirement prevents virtio-gpu-gl from being
realized without an OpenGL-enabled display backend, even when
DRM native-context support is requested.

Allow device realization without an OpenGL-enabled display
backend when DRM native contexts are enabled. Retain the
existing requirement for configurations without DRM
native-context support.

Together with the preceding change to virglrenderer
initialization, this removes the OpenGL display requirement
from the DRM native-context initialization path.

Signed-off-by: Deepika Singh <deepika.singh@oss.qualcomm.com>
---
 hw/display/virtio-gpu-gl.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/hw/display/virtio-gpu-gl.c b/hw/display/virtio-gpu-gl.c
index 2b7a41c466..46dfc72ef8 100644
--- a/hw/display/virtio-gpu-gl.c
+++ b/hw/display/virtio-gpu-gl.c
@@ -124,7 +124,10 @@ static void virtio_gpu_gl_device_realize(DeviceState *qdev, Error **errp)
         return;
     }
 
-    if (!display_opengl) {
+    /*
+     * DRM native contexts do not require an OpenGL display.
+     */
+    if (!display_opengl && !virtio_gpu_drm_enabled(b->conf)) {
         error_setg(errp,
                    "The display backend does not have OpenGL support enabled");
         error_append_hint(errp,
-- 
2.43.0


