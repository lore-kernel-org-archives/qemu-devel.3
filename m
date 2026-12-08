Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 302A5606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 18:36:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jO6ile97;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GIqMc6XZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb03M-0000SO-FS; Tue, 08 Dec 2026 13:36:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xb03K-0000Nx-DP
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 13:36:38 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xb03I-0005Wv-Mz
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 13:36:38 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8I7GmP3497987
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 18:36:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 yen3Ms9piO4ca5wTDKWg0lRHbYmFIpMgvP264rqFZIk=; b=jO6ile97TV9joara
 8dYE1yoJ1hpqPFc+ObY9qjKkpc/8FfvJqikIauLuRLYoKAPQexTxLD2d6+NycP+b
 66e3Rm+H1zJ5EuiKCduyEBfgeWtgIOqMCM2pAaOah+ohgmJPkVcu/ctu92ySsVjp
 mjNimm9f3sw7LDrW8OghKubiWZDd/QXxDiUegPGP4TvRDNFtIT1KDfSTI9fx8APC
 hxmCDEFw4mYx2xF1pQh2mERYMn5UF63XTIv6RY7P37D1ki6BGp/gp9nzEdVxXk/r
 yqtKttVvzy1kzvc1H4xdfrFAlV9TiRmoyDDe4rsRVsBe/Uh1CJJW++YGI5lw9OPt
 bO2bWg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hcvq0a-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 18:36:35 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-949b0d322fbso25503585a.3
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 10:36:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796754994; x=1797359794; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yen3Ms9piO4ca5wTDKWg0lRHbYmFIpMgvP264rqFZIk=;
 b=GIqMc6XZ3POd5Sy+n7kO9Es4oFku90LY0lZZ2BkvLZOFRL1OCJVJtd/6mdBXAF92j1
 SfK8H972WU3HGpWWdUnN03YqTB28OncxJ8q3Q92ud0dV99HlInrfzwmiRxIqvFCFKgdt
 PcKvn8HxebAGhZFzdCZ3HzOB7eFCI9LJs2WULJajqGYoldKQfCGcni5WjT0AL/7iAK1M
 7MQR9wVM93vakofVkvaYQATGbq4Ucyu9bQIFOYvQqwrPMUzWzflFWjyCLqN7RVU+V8Yf
 4iu2vFlb2xN3TVHBVisFhsuGxTVv7RQJLDQSVmVZ9rIu6Wv6nFVLcn6NQj1gxGoYL/xY
 hryA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796754994; x=1797359794;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yen3Ms9piO4ca5wTDKWg0lRHbYmFIpMgvP264rqFZIk=;
 b=wip9L3NdiAaT3XqLV4zgEnSr6AzkFUvIeoa733ilsS/X9FioVBtt3WP7ry47v32qvi
 auzXoxOdiwY32nGJo5C4TnRr65HjEREeDSJMvzBTmWkhT4ygSnwSm44Kx29YrBpjS1kd
 2p/LEh9uMwYMV6wS4hapajQ1VqIhAsVLWffS4QEq7VZP2Xz/MFsKXdNDJPWV5yDFYl99
 5m/CzjjjLuhJWHy+r3jwOEKKNM5XwYeJsLX1rwTZ1cPT2wFIVhN5234q+EBGX63Feb4V
 MQ4GYdGn1AUJUNapcXh0RQN/K12zCaF/d6XLVU+/nZvInyatL76rrlqFidwM/3+ej31K
 R1cA==
X-Gm-Message-State: APuU4Z8LW2rqmvEj+l/mA7aOPilNannmfcP9FafgpM+3+eLhpksSdbM7
 E1DH4lPi/AR5RlHKaMXf8Iqun88bVu1Wyhf9FNol8Ug34mmcqvlkQy2XpJWdMZ/GRcywMfmWII6
 Ks5X5zyMGvO0RBrP+WGO2K1HINQRdEBRasoOcLbkYynZ7R2ZQyjXmI1Lnsur+IaKgy9bT
X-Gm-Gg: AZFdTZfAt4xiy7I/dYSG+ii+Lyk1en0f5ggOrJx+S2BvIk3zE9es6arpAfCroS76L7E
 sS8EOgV0PxgzwdA2TMn/j+5OSLL84adhCTdP9P9v7JfMi6/7/JphEbWzBz4dAk/g9etgJI3VC9d
 dbzEMWuAmlQOS+/YYVgWK5UjvD33zClq2/5mxEUP2yQhXkhoiA8S3c8mUJZqkBEAKml9dTYUovo
 ET4rRzdJyeDk2pdWexGhJKS0u7oDkRa+TSChb4uJh2/0gBTfeI2wUQcLMUOVEc8+oSTfH8YHGkB
 Z+LaktVkmOxTrgyY8WcSjg3rOq0M2w7bDzwxQVGMHtb1o7wvek/eif9xiLDdk7mJc890kqkOy2t
 NVuJq2ncjdVuXLebY0fMg54RlVBGkAr5gg2LoiD+Znwi93+WyZ682SwHbMdQzc6t3woqMEKi0fc
 q/PuT99CTJZhuDkQ==
X-Received: by 2002:a05:620a:2b4d:b0:94a:8bf:19b3 with SMTP id
 af79cd13be357-94ac2ccbdf3mr78122985a.10.1796754994238; 
 Tue, 08 Dec 2026 10:36:34 -0800 (PST)
X-Received: by 2002:a05:620a:2b4d:b0:94a:8bf:19b3 with SMTP id
 af79cd13be357-94ac2ccbdf3mr78117385a.10.1796754993549; 
 Tue, 08 Dec 2026 10:36:33 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0ed116e1sm2294815e9.1.2026.12.08.10.36.32
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 10:36:32 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Subject: [PULL 4/9] hw/net: at least one TX queue and RX queue
Date: Tue,  8 Dec 2026 19:35:58 +0100
Message-ID: <20261208183603.93556-5-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208183603.93556-1-philmd@oss.qualcomm.com>
References: <20261208183603.93556-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b184e33 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=p0WdMEafAAAA:8 a=pGLkceISAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8
 a=wXzd8IVcz6938bh3cgAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: yxKA0-UgMsz3Q7u7wU8FR8jIu5jIRhIM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2NyBTYWx0ZWRfXwJXTpNhZ3gpJ
 g0QOF35RPMLoDVnyhcBmZ1MWO34o/1feGBak6WAZIQD2OAxOG7f4vCKNvzhE8Ng8QxUSzY5+NLY
 Tgqr4mp1QNFgnWhaxtXRE81/4GwenWpI8EQkFQvNnV/kCZggn9JKvpP/T3yYUOxsuNbqBAaSZ64
 i5Ah4ERl0HtbM11ZU7XwhZOlT7RroDX6XjQ/GWhKi51caDl6X905MuT7W/gUHucfAHsxlboGcux
 2AhhAAV4ImbUMFxZV2Iis7xdfC7SuGQdVdMHlfL4FejNdUFIWH2lkrBRxTXbcKB1e0BjifNsFDm
 hLTsMpjmqnlBwsD7JEEe58pUGb5mpCIsNwhYVquFP4d5puPx18l+IPy0vc6bF7K7RD0kEOQMpG+
 1XUBvfJd4tBnjoI2AtnaCdFGVNSxajSgL7b2/NLrmKR/HzPCKqfjwRIvUYqWa99ucZKV589XL63
 KSmRTEityEfRSVfnChg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2NyBTYWx0ZWRfX/+l26JIYUXYJ
 yw+YMfsUzglf1BhFjFMd3t2A8JU9SL3xingVvDIddVxcjSnPcg1IItv1CEJk1ZRIAxPWnIhNUDe
 15Ixew+E5YjLkCMFVesXhQG/4tH3OE4=
X-Proofpoint-GUID: yxKA0-UgMsz3Q7u7wU8FR8jIu5jIRhIM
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Andrew Nguyen <xmphyr@gmail.com>

Previously, there was no check for a minimum number of queues when
validating a VMXNET3 configuration. Therefore, a migration state with
zero RX queues and zero TX queues would be valid, meaning there are no
interrupt indices to validate.

This change will require at least one RX queue and one TX queue. Although
there's no public specification for the minimum, zero queues just doesn't
make sense. Guest software doesn't tend to program zero queues and other
parts of vmxnet3.c implicitly assume a non-zero number of queues (e.g.,
vmxnet3_indicate_packet():1052).

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4729
Reported-by: Karl Mehltretter <kmehltretter@gmail.com>
Signed-off-by: Andrew Nguyen <xmphyr@gmail.com>
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Message-ID: <20261203-4729-out-of-bounds-rx-interrupt-idx-v6-1-6a0a4066fcce@gmail.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/net/vmxnet3.c | 29 ++++++++++++++++++++---------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/hw/net/vmxnet3.c b/hw/net/vmxnet3.c
index 24c551a0547b..c5c0fdd84795 100644
--- a/hw/net/vmxnet3.c
+++ b/hw/net/vmxnet3.c
@@ -1382,17 +1382,18 @@ static bool vmxnet3_validate_queues(VMXNET3State *s)
 {
     /*
     * txq_num and rxq_num are total number of queues
-    * configured by guest. These numbers must not
-    * exceed corresponding maximal values.
+    * configured by guest. These numbers must be at
+    * least one and not exceed corresponding maximal
+    * values.
     */
 
-    if (s->txq_num > VMXNET3_DEVICE_MAX_TX_QUEUES) {
+    if (!s->txq_num || s->txq_num > VMXNET3_DEVICE_MAX_TX_QUEUES) {
         qemu_log_mask(LOG_GUEST_ERROR, "vmxnet3: Bad TX queues number: %d\n",
                       s->txq_num);
         return false;
     }
 
-    if (s->rxq_num > VMXNET3_DEVICE_MAX_RX_QUEUES) {
+    if (!s->rxq_num || s->rxq_num > VMXNET3_DEVICE_MAX_RX_QUEUES) {
         qemu_log_mask(LOG_GUEST_ERROR, "vmxnet3: Bad RX queues number: %d\n",
                       s->rxq_num);
         return false;
@@ -2405,11 +2406,21 @@ static int vmxnet3_post_load(void *opaque, int version_id)
         vmxnet3_use_msix_vectors(s, VMXNET3_MAX_INTRS);
     }
 
-    if (!vmxnet3_validate_queues(s)) {
-        return -1;
-    }
-    if (!vmxnet3_validate_interrupts(s)) {
-        return -1;
+    if (s->device_active) {
+        if (!vmxnet3_validate_queues(s)) {
+            return -1;
+        }
+        if (!vmxnet3_validate_interrupts(s)) {
+            return -1;
+        }
+    } else {
+        /*
+         * Device inactive: ignore incoming state. If the guest decides to
+         * later make the device active, vmxnet3_activate_device will overwrite
+         */
+        s->txq_num = 0;
+        s->rxq_num = 0;
+        s->event_int_idx = 0;
     }
 
     return 0;
-- 
2.55.0


