Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A2C606A327
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 21:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S5+0R1jE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RQMvYiwN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY9LM-0000R0-37; Mon, 30 Nov 2026 16:55:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY9Kp-0008BU-2T
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 16:54:55 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY9Km-0000jR-QP
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 16:54:54 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQ9Oj3326886
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 21:54:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 4a/s3f3xUpvlO5Tbvs4KvRAcCWgQsf1YnIVNEGnkFz4=; b=S5+0R1jE7AAkCTmC
 alfoSC3PiFiscnHTs/cjKojNUNk+014ha47S/7YrVgFyDdNxd/hEd+OaW8gE/QZn
 NuJs3Y4RB0r2wS8woiRXX948OS+rw5UVZb+nS/ZFps3wEVgrxxga2AinNrUH0hWz
 wPAf7f88MTghz+jnjn4t4/e/BxkBfQzlCe7o7xVIVnUyhI+D8Y4pn11i1azFecK3
 0wCMqKij+JrHD0t9B7VCOEnhupYszBrfkK4Dc30RhxZcOaQt4TckivMHd2tU1bEn
 4CyMbcqwC/GvjWoHpjkwYtFy5lYm/dikJMp7kstyYRJpjbuvA2Ouk0DrH08w1v3C
 eo9hNA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793jt4s-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 21:54:50 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-93f6f4fe531so1660984485a.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 13:54:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796075690; x=1796680490; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4a/s3f3xUpvlO5Tbvs4KvRAcCWgQsf1YnIVNEGnkFz4=;
 b=RQMvYiwNwD6sedeOlPQvh+fzVrBi7WdPjYvENnd9vCOQCOME4YcknKoWBZCX6RUp18
 L1qDXW/wrr6wS+a5Qf7c8ekEgtlFBp4eGctzG+Usb5Lf2SX1B+FwlBTMIHOmw4zR7acW
 EtRJeP2oD97SaE0PiniO0C4fm5WtjSB67/+F4MT1uugXgxhVIV53YQR4z+lC2Xdc/TiL
 ItL7wUNKgrsh+IGVQdLmFWw1hWV5gdeA1Oe4PZ4Khkp16V1McJ8B49NqrE0BMJvUKqqV
 S3Y2r9k6CwxxMYFCQW4qO0MtvKChdSVEiSpWntIAX/BrFi4i+RJjxpv2bZJOdCBh+itY
 jBwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075690; x=1796680490;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4a/s3f3xUpvlO5Tbvs4KvRAcCWgQsf1YnIVNEGnkFz4=;
 b=k+eNbkR5WlUFFWb0zZ7Uhpz3RoRTiWVOoj4C8jOsDwEgMGkInOekOr4jKmH8gkSZTC
 b/JGw5J7NoMsDWR7XT8XWd/wDnlZi1TT7WkcLf8Jw/X4w6fWypsCpqx4NSDb9ZdzLG8K
 ccwfmfLK+9b+MZ/IFugJuLqzR1B1D8DqfgNbJnnX4c73dTwK2Qo/TmnaVNwLRF0TF8uC
 tW877p3iOHZQktpp5NXh39c0dJgI2d6hTYrGT7dK5uEHomYk50awCWXBFT+KQnXDajSC
 Lc9W/Q39stHmaycY+QZL04RY+tDsrX5x8xFQ8fOoKil4Kwr8dC4fo/1Rmo/Id1uXzpym
 IAMA==
X-Gm-Message-State: APuU4Z9faITFrMV76xpyAmdPqfTLj1Vp16v8JIYdB6xNRVdOB+vcLkXd
 0pmfQfGGrr/eTkX07BTB0+7mtubtBqArc4iKNbDDAoWRT0COYyIovpledQejeHupGPrK4V4L5YQ
 tXKEWwnwModC/mdHIyGoQy6aRGUC9H0Vb0ylUWtq+Ufl5KAcV/AB/OsaLrdv+wu+XKw==
X-Gm-Gg: AZFdTZdx6Knn25V4RjxuA32S7+wFYSjDBtxt504RFc+6ufZdkZptv34XoM26pi1gxph
 odsXLhVoL2ksFpZFqNIyY71blyEn2s9e6mBpbI4gPKosDFqcyOFKFhsUiyTEAuSNsVZcxkicyeK
 1t3zspXj2ibrp16m8ENSFO7bft4GhHPFjv3u21NMoxoZIXrOQvS7JCxCqGeRGmIfFIMg7YeH328
 wdixPa3zJ0abGKXAjdNCHTVKAAb410SRbQowtd4pUd8PRXLaTAHKS9kt3jomuZeTPXNdCZcUjGB
 prJ+bo5Nfd/TDHYc2AGOLrseP+ToCespXGre355/QEG0qrdvwiE9zJYzWOSwePiYHWOARGurdJp
 3fl3dcxnCLokXMOLaBfEmhAvn+nlaonWW4ARTspPyg8EJGlmn4ui9GfE9zoPLA+U56wKR4mV14k
 HqzyKTv+yYUt9xO09giR9CBFQvJK2pAsBwJqbB4UlF
X-Received: by 2002:a05:620a:2702:b0:949:6fd6:d05c with SMTP id
 af79cd13be357-949ba9acb3fmr6203842685a.42.1796075690170; 
 Mon, 30 Nov 2026 13:54:50 -0800 (PST)
X-Received: by 2002:a05:620a:2702:b0:949:6fd6:d05c with SMTP id
 af79cd13be357-949ba9acb3fmr6203837785a.42.1796075689573; 
 Mon, 30 Nov 2026 13:54:49 -0800 (PST)
Received: from localhost.localdomain (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853b216esm1025552815e9.12.2026.11.30.13.54.48
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 30 Nov 2026 13:54:48 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Subject: [PULL 07/11] hw/virtio: Remove hw_compat_4_1[] array and
 "x-pcie-flr-init" from virtio-pci
Date: Mon, 30 Nov 2026 22:53:56 +0100
Message-ID: <20261130215401.90201-8-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130215401.90201-1-philmd@oss.qualcomm.com>
References: <20261130215401.90201-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4OCBTYWx0ZWRfX/ZKETYWVP2wz
 OTvT9UPCexyZbO/BXa26217d+E+VkiJrHJWXBoMN9gsrilPjzljZ8ym7hGcxNSTVcU84Jk3LcJp
 +kpt+F47r6HIltXx3UjfpU87mOT7foY=
X-Proofpoint-ORIG-GUID: rWPgO6FZEXp-PqqGzd8adEarsU_fKpmH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4OCBTYWx0ZWRfX2YTi6fBExAsL
 MqeNHmfCvEryINPR64azMHikhuNMpudh5TPaV1dow6YmDUEcgWMPCnflqu4QZ1e8XIxcDfV2VRb
 wUbwCUenZGQjAvg0IA1+Fzxo2h9D2iw521MBoLFmuBkdAuE8HaoJkOl/aq914NoyG60eufB8uO1
 yoKtJQIAny2cOHtizAJMDhdB21I1XDhGO/OMj0qBkOtA9bxmpvgVdjxRBFkaJcSlGBnWVUKBzca
 VvXc5nhv95mdRORWRzzuklcUtecqMCv7xWDPWMbQnQ8MtwshCj1fuNneq8HRTNAFWrNWc0mH+G+
 ajQd4OpzBINKiGva4IUaSEa2h+L/CmeA7mlM68euoOWDqPGFHrWsGEnfGtByo3dv5Sr6CnxNLtW
 vX2zcVS1C41fScD0AkwVHYoynYBV15k0JudTPIgDMYZmsUFBsHEb4GZPejxIx558bLWQoergYFU
 FaASGhVa8fWRdaGGN5A==
X-Proofpoint-GUID: rWPgO6FZEXp-PqqGzd8adEarsU_fKpmH
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0df0aa cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=20KFwNOVAAAA:8 a=EUspDBNiAAAA:8 a=UuDPamO3s9MHWTQS6y8A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300088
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Thomas Huth <thuth@redhat.com>

There is no machine left that is using hw_compat_4_1[], so the array
and the "virtio-pci"->"x-pcie-flr-init" setting can be removed now.

Signed-off-by: Thomas Huth <thuth@redhat.com>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Message-ID: <20261127144059.278754-3-thuth@redhat.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 include/hw/core/boards.h       |  3 ---
 include/hw/virtio/virtio-pci.h |  4 ----
 hw/core/machine.c              |  5 -----
 hw/virtio/virtio-pci.c         | 13 +++----------
 4 files changed, 3 insertions(+), 22 deletions(-)

diff --git a/include/hw/core/boards.h b/include/hw/core/boards.h
index d0e4ad98201e..a45495db81f1 100644
--- a/include/hw/core/boards.h
+++ b/include/hw/core/boards.h
@@ -893,7 +893,4 @@ extern const size_t hw_compat_5_0_len;
 extern GlobalProperty hw_compat_4_2[];
 extern const size_t hw_compat_4_2_len;
 
-extern GlobalProperty hw_compat_4_1[];
-extern const size_t hw_compat_4_1_len;
-
 #endif
diff --git a/include/hw/virtio/virtio-pci.h b/include/hw/virtio/virtio-pci.h
index f033237035a2..b2738ceafacc 100644
--- a/include/hw/virtio/virtio-pci.h
+++ b/include/hw/virtio/virtio-pci.h
@@ -35,7 +35,6 @@ enum {
     VIRTIO_PCI_FLAG_MODERN_PIO_NOTIFY_BIT,
     VIRTIO_PCI_FLAG_PAGE_PER_VQ_BIT,
     VIRTIO_PCI_FLAG_ATS_BIT,
-    VIRTIO_PCI_FLAG_INIT_FLR_BIT,
     VIRTIO_PCI_FLAG_AER_BIT,
     VIRTIO_PCI_FLAG_ATS_PAGE_ALIGNED_BIT,
     VIRTIO_PCI_FLAG_PM_NO_SOFT_RESET_BIT,
@@ -64,9 +63,6 @@ enum {
 #define VIRTIO_PCI_FLAG_PM_NO_SOFT_RESET \
   (1 << VIRTIO_PCI_FLAG_PM_NO_SOFT_RESET_BIT)
 
-/* Init Function Level Reset capability */
-#define VIRTIO_PCI_FLAG_INIT_FLR (1 << VIRTIO_PCI_FLAG_INIT_FLR_BIT)
-
 /* Advanced Error Reporting capability */
 #define VIRTIO_PCI_FLAG_AER (1 << VIRTIO_PCI_FLAG_AER_BIT)
 
diff --git a/hw/core/machine.c b/hw/core/machine.c
index ed9bf8f5008f..8342a3bb94c4 100644
--- a/hw/core/machine.c
+++ b/hw/core/machine.c
@@ -235,11 +235,6 @@ GlobalProperty hw_compat_4_2[] = {
 };
 const size_t hw_compat_4_2_len = G_N_ELEMENTS(hw_compat_4_2);
 
-GlobalProperty hw_compat_4_1[] = {
-    { "virtio-pci", "x-pcie-flr-init", "off" },
-};
-const size_t hw_compat_4_1_len = G_N_ELEMENTS(hw_compat_4_1);
-
 MachineState *current_machine;
 
 static char *machine_get_kernel(Object *obj, Error **errp)
diff --git a/hw/virtio/virtio-pci.c b/hw/virtio/virtio-pci.c
index fe2e545c3023..9ff8b63d090e 100644
--- a/hw/virtio/virtio-pci.c
+++ b/hw/virtio/virtio-pci.c
@@ -799,10 +799,7 @@ static void virtio_write_config(PCIDevice *pci_dev, uint32_t address,
     struct virtio_pci_cfg_cap *cfg;
 
     pci_default_write_config(pci_dev, address, val, len);
-
-    if (proxy->flags & VIRTIO_PCI_FLAG_INIT_FLR) {
-        pcie_cap_flr_write_config(pci_dev, address, val, len);
-    }
+    pcie_cap_flr_write_config(pci_dev, address, val, len);
 
     if (proxy->flags & VIRTIO_PCI_FLAG_ATS) {
         pcie_ats_config_write(pci_dev, address, val, len);
@@ -2309,10 +2306,8 @@ static void virtio_pci_realize(PCIDevice *pci_dev, Error **errp)
             proxy->last_pcie_cap_offset += PCI_EXT_CAP_ATS_SIZEOF;
         }
 
-        if (proxy->flags & VIRTIO_PCI_FLAG_INIT_FLR) {
-            /* Set Function Level Reset capability bit */
-            pcie_cap_flr_init(pci_dev);
-        }
+        /* Set Function Level Reset capability bit */
+        pcie_cap_flr_init(pci_dev);
     } else {
         /*
          * make future invocations of pci_is_express() return false
@@ -2418,8 +2413,6 @@ static const Property virtio_pci_properties[] = {
                     VIRTIO_PCI_FLAG_ATS_PAGE_ALIGNED_BIT, true),
     DEFINE_PROP_BIT("x-pcie-pm-no-soft-reset", VirtIOPCIProxy, flags,
                     VIRTIO_PCI_FLAG_PM_NO_SOFT_RESET_BIT, false),
-    DEFINE_PROP_BIT("x-pcie-flr-init", VirtIOPCIProxy, flags,
-                    VIRTIO_PCI_FLAG_INIT_FLR_BIT, true),
     DEFINE_PROP_BIT("aer", VirtIOPCIProxy, flags,
                     VIRTIO_PCI_FLAG_AER_BIT, false),
 };
-- 
2.55.0


