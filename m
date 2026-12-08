Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B3E606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 18:36:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NPwcrhbi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HA/t+AzW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb031-0000Am-L1; Tue, 08 Dec 2026 13:36:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xb02z-00008o-Ct
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 13:36:17 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xb02w-0003lw-7O
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 13:36:16 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8I7CtO3497823
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 18:36:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 FA922Y3x9U0sujWVMp9WTQa5ZHfmT6ohRlMQEXKhUec=; b=NPwcrhbixvannNm8
 YEN1NCtQV1cLqNQylc9OgGlesLfyzLSVvL7Ag6VJrRZUnvZ4UW+MbmJe788RJMxO
 oek5jyy9X16jLdBivsRhPruyphQh4MaZJToeSZUZTdvBA+f/DxfOyJXDg8CBBA//
 sOdVYceTT/P14HiKn8A89r95uelE1F2IedB/aom+luA5iCqCf+FHwJlGq/7XwjJH
 NeJhqN6q8ACvIWejkhezbHI+qPa2wFoH7NVWd29L2mriD14Hqd4/FuuNeeXHsGZd
 YieQH6xBRZfkUHLg9svTOrBOn3M0039fjzewhGD9WrmdMzRafjJ4pTru12mlmT/x
 mDv8Kw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com
 [209.85.217.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hcvpxx-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 18:36:13 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id
 ada2fe7eead31-7d57f6ea49bso16038137.2
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 10:36:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796754972; x=1797359772; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FA922Y3x9U0sujWVMp9WTQa5ZHfmT6ohRlMQEXKhUec=;
 b=HA/t+AzWECM5Eo0ejAExc5r3t/ayuaMI5/mzAqsSlEXsjMIRQmEbvBdj3h9km92UX5
 xNAb4SYROVGp7CjdZnXrjn9bG/9gXAcytyMFsU76SuBJIXOIuLdcy4ynmcY/wpIzLhDF
 jLmu27j4Ea/HzqrJr7jo7xRcwj+yJIe2+6oHodGgEdxuLW84ydmqxhi94hmdS5Feak0p
 K8dtPpfhv2T/Ls6AxUJtRUQJjUIg0KOhQ6kVEaOt55Jl5N+XYHiNBEA/sVEEg8xuA9rf
 4dR9LiIy7F7tgqiUm+x8PUa3pOPAaKgC0P4Dcz1aJXmU1+I0y5s80YBjQ1Tc4uIc2/0q
 pk7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796754972; x=1797359772;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FA922Y3x9U0sujWVMp9WTQa5ZHfmT6ohRlMQEXKhUec=;
 b=FmF4lJilo2S/HXc3PoTZAnBRJAGtHU64t5XckI6PcwGu2oOMHEXXKJacU0GoQpGVwN
 nKtQu+17Z31Ni6Y7B1Avnm9VRh3ZHb3Zli/1Py3uOgFu6bvO5HGRYVq0XmjENoz8fmGY
 6vYvSe9tt/dlKFyC6QfQH5g4LFx7OVCG8bVrOsHdwwvLFYOqgZgnQopiM4YREfhLBacv
 24QxlRfWufqVWz1YTA6EE9Vr6xZgzZgYwxWQWxAhLeaWkJlpsgnsBOPjO37n0gKV0h0L
 nlL6nKdo2g38eI2ExUt/NO3dEF2L3RCQzCrz3GxWQMCE0WftRky7x+NhmwYJzfBKffiH
 RMKw==
X-Gm-Message-State: AB4q+uFY/+0HjdpyVO4ziofxVMl+udo5EyBfs1O8JJEh9zLX0OcfwsQA
 LPPhEkCO0GSqUgYpG2DnSMayvJIPKlCwBlZegBaGLaGs+UsxFbQdWXcd1TY6oHh/F4/uKeWyken
 koqkLMuqoc+1FXzYAyCVdzKhZE/6f1HpPfJG64+q/AylAlj0Xp/8z2XCWzxo4HD5gVlvA
X-Gm-Gg: AZFdTZcofrEL5b27ko4dnn+YB0f6Vd7pKrSib6ZkuJhRKR+/Z9Rr+VraM3iB+1Jk1M9
 ganNaE/kLJQOWOfjm39X0bjCXDVCGfJfG0u2j1nmLGJz0CBm7JVFMS0+DgEAlSog5+dEv+u0OCm
 KufulBosqxHxqEfoZqSTbS+vaTQ6a19McJyzwro2YRsD4QfUenMisre+DjcB8ZUtnnBEqVxpplG
 mQRbZE2sXHGyJO54/zUspXScZe6nfseX5q3vJ5ZkeLtToQ1ggUyYK2FnDuLzYMuM1QAB6u7s3aj
 QrRpj9nzKp84JciKPcSZY+dqQOVRKfvP7UAoeLzerpEQEhqaSWRelY0pVYHT+kD7ySZ5um7oaZS
 Wtp4Iaj+htPN27zKvD0atXgcEuI+QejCqvSJlnLHPqOXZep0SURNpd7U5EojiTtuDpuHQkogCE+
 DWXUEWfoHz1sjnLw==
X-Received: by 2002:a05:6102:b0f:b0:7a6:d11b:16ea with SMTP id
 ada2fe7eead31-7db48e685a7mr35066137.6.1796754972380; 
 Tue, 08 Dec 2026 10:36:12 -0800 (PST)
X-Received: by 2002:a05:6102:b0f:b0:7a6:d11b:16ea with SMTP id
 ada2fe7eead31-7db48e685a7mr35043137.6.1796754971838; 
 Tue, 08 Dec 2026 10:36:11 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e023ca6c2bsm811504f8f.5.2026.12.08.10.36.10
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 10:36:11 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Subject: [PULL 1/9] hw/virtio/vhost-shadow-virtqueue: clear ndescs after use
Date: Tue,  8 Dec 2026 19:35:55 +0100
Message-ID: <20261208183603.93556-2-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208183603.93556-1-philmd@oss.qualcomm.com>
References: <20261208183603.93556-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b184e1d cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pGLkceISAAAA:8 a=69wJf7TsAAAA:8 a=20KFwNOVAAAA:8 a=EUspDBNiAAAA:8
 a=7sxNodpkr9l_ikh9EqYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-ORIG-GUID: xpThB25eBiDkYOmlsQMxVJ2yoLV8Kqg1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2NyBTYWx0ZWRfX9z+RXGT8RCV6
 cgj2eS3vQtMbR4a4zwrvRe1yfJGF525yxql1B58PuDyUC7VOZMTDVnlTSM85tz8/ItMMJTF/6wE
 Kz16IVzQ9IPOuAr+fb0QAmo1nh5+57nQ9nXc8R+pxCGlPAStPeLi7oJylgXdotwLej/GnM1ZkRB
 g9gqMnIiVOttdHPaLwZSQ0TcperHJtTaNNK5TlkgDlXHgt9Bl2UYhDxMHHcBpxwe1Pub1H6L+1o
 E48gN2/IKdYkxHQV99EUyl7G1NBiRaWLqEiBkptXmm9fNn+QSnQNdFIFJFUCXICJ5kQKe05Na9d
 f/tC/0L8xlYmN+cyrtFtBxMU9kbwB5ljGd2QSKRZx3ysNSWo6RV2EC1VZUYDnvBCA2qeBJxpZPS
 IZ0RtczGxkGJVWRrzd8HjydGiVFuNpMDsAoiWvrli+Qv3LwPm5k/CYbt8b4X4mEQte7ltdpzp4d
 QQmr7Uip2nhFHT/Qp6w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2NyBTYWx0ZWRfX2aYnCLETx0s7
 GwtNiUCk84nP78jw5Ue+zbVs3rjxKIYg/qdu1KCD6rjfA+N05VTVe67vq/vlbtjwmBCVAMwbHoN
 yPXVivWxHlOUfNVHbKNLSmp5PCILhG0=
X-Proofpoint-GUID: xpThB25eBiDkYOmlsQMxVJ2yoLV8Kqg1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080067
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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

From: Connor Kite <connorkite@gmail.com>

vhost_svq_detach_buf() uses the head descriptor's ndescs to find
the last descriptor of the chain and reinsert the whole chain into
the free list. vhost_svq_get_buf() currently clears ndescs before
calling it, so multi-descriptor buffers are recycled as single
descriptors and the remaining descriptors are orphaned.

Zero out ndescs only after the buffer is detached.

Cc: qemu-stable@nongnu.org
Signed-off-by: Connor Kite <connorkite@gmail.com>
Reviewed-by: Stefan Hajnoczi <stefanha@redhat.com>
Reviewed-by: Eugenio Pérez <eperezma@redhat.com>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Fixes: 7291b1a5f8b0 ("vhost: factor out the detach buf logic in SVQ")
Message-ID: <20261123231319.377104-1-connorkite@gmail.com>
[PMD: Reworded description]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/virtio/vhost-shadow-virtqueue.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/hw/virtio/vhost-shadow-virtqueue.c b/hw/virtio/vhost-shadow-virtqueue.c
index 462c86dc1e22..1afd3edf8786 100644
--- a/hw/virtio/vhost-shadow-virtqueue.c
+++ b/hw/virtio/vhost-shadow-virtqueue.c
@@ -604,6 +604,7 @@ static VirtQueueElement *vhost_svq_get_buf(VhostShadowVirtqueue *svq,
                                            uint32_t *len)
 {
     uint16_t last_used;
+    VirtQueueElement *detached_buf;
 
     if (!vhost_svq_more_used(svq)) {
         return NULL;
@@ -637,9 +638,10 @@ static VirtQueueElement *vhost_svq_get_buf(VhostShadowVirtqueue *svq,
         return NULL;
     }
 
+    detached_buf = vhost_svq_detach_buf(svq, last_used);
     svq->num_free += svq->desc_state[last_used].ndescs;
     svq->desc_state[last_used].ndescs = 0;
-    return vhost_svq_detach_buf(svq, last_used);
+    return detached_buf;
 }
 
 /**
-- 
2.55.0


