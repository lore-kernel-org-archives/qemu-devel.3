Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9514606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 21:22:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D2qr2RMc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A2CdMdXX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc84b-0002Eo-Qm; Fri, 11 Dec 2026 16:22:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sid.manning@oss.qualcomm.com>)
 id 1xc84Y-0002Ea-QK
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 16:22:34 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sid.manning@oss.qualcomm.com>)
 id 1xc84V-00047o-7K
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 16:22:33 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBK7MPr719339
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 21:22:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:message-id:mime-version:subject:to; s=
 qcppdkim1; bh=I2+EXrRJK8rdlBYohmWxlJmedKR20jsLBZVsnSccj4Q=; b=D2
 qr2RMcs9eg9iZnkvW+b4ROuBabTda0PZIyc7+H4GZn8r3c6W6FeC6G8J4M1xmLkz
 bqkgJCePIlsTxtoTN1e91twXsFkgvYiHaLatCwrxyxC3uuit/zat85cbekdu9cp6
 C7arVkvzFCtxiSQJdmQNbJEpeiQMDY+1kFzRQfJvqulL29fDmgdL5HUgfeY2qwBG
 areWCyr0iQkwE9HNWVTT9Jqg4BCSrYgRYup9WGMGC36/X2hm/B9yS+d5wxSxLvP+
 jNEGWbt2m9X0XuzzsU7blWqoZdwxtl6Dxl3JF/qBTuZ1tE2mER4RSPFPngujzMpS
 VCbhijm1XzPbbVoZx/rA==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com
 [209.85.128.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgq2prdkc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 21:22:28 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id
 00721157ae682-8b50256700cso19992517b3.3
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 13:22:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797024147; cv=none;
 d=google.com; s=arc-20260327;
 b=ULF9bVgqRIlj0xOvIjexk68gh6npwYVCDoMCd7dNzGVZEIV+e4feYq2b+xZpX/Qslo
 wMGlU2EHRLyB5DosVf6WeLJRE+zKMwrx+c6LGtw+IY9QHBgywK0JTs1F90Ettm0Ay+lk
 cjhB98OuWOzVFmTuy6KhCdHvRs5IdJ+VRDhLZG/CAbJhaSIWDRcvKnyuyuu0T1Umo0GZ
 7n7oS4GBO97Q6t3BGw+Tekc8vRpTcLmlvoOQ+ocnCGzZtEFBi7jjq6jO7WIF/oXOEb72
 4wd7r1PKNzSH06md8vBZti9t4kYIpThRT50UDJ0rej8PgQD0fvX0/kYtSnh72LZqn4/4
 ptNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=I2+EXrRJK8rdlBYohmWxlJmedKR20jsLBZVsnSccj4Q=;
 fh=5317mX6oGDg6Sxarguik4hys36RBivYPLmpzofA2CWw=;
 b=cVho4IPBPseps6HRKC7DJhdR5zpplCS5K3/6szkRfu2+NZ7jc+PAiIotGG8pFQGLrY
 ArmznHdBmxTaBUPH2zDcfJCXKLM4Y//4mec2zF6fqid4MGHG5bc2vVNf6Ain76wkkNK9
 aUQE+nzIzEAzIhlpJDyhV9fw6hRTqgtSomhhs4ShZeukH5m9iWxYkCSb7Ozh3eP6XeOn
 iuA1ozlgswZR2OSFd4c2gZejbStbjtTgFawxIrYHjPESGzlrkEPUnDCoFuN5+7YwR4mS
 mCBynI/e5UkB0hKL+ze2lcDv34GdB5ixfNbhiOkokMDXHZz2eX1mvE/h6uduMtUoBzxb
 pnuQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797024147; x=1797628947; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=I2+EXrRJK8rdlBYohmWxlJmedKR20jsLBZVsnSccj4Q=;
 b=A2CdMdXXjzWGGu+YW1xJyIKzMoCSXN6ii3EOORiUZteSig2e5dx9StpniH9YvKwHEm
 Ym6y3xTsuhTtsHf3Gs9/pQGWp3dISdV/QzTIXZYXEFY5XZKhMui+So67LV6O7XQj2x1V
 crbFxr9UZundeR68ngwYihPKSVRFkdD9D9yr6uo0RZADViL07Wnl4ucw46EaVyRgwXYf
 96bQAAqF4SRFmRETRE6trRaG0AMKi7XCogjPlrTcTym1yhLc0OGHcoeqY7B1eTaI7waj
 RBwCdocZr5eIu5pXznNbm9MabW5pxBWlAzD7fwcQT0RCZlM0HPipzuAkHyKGptGTMDl5
 jTwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797024147; x=1797628947;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=I2+EXrRJK8rdlBYohmWxlJmedKR20jsLBZVsnSccj4Q=;
 b=mYfwNOuocAWpM2wsEgIKgY9u9FE0KvnvAdTuQeSMZJuX1rHLjC+qa/NADmAUoAXzJk
 n/mWU+O1owh4GWBFJo73RYSS//M3MFHBa3YQGl5HqhrGPMExQRE0GK65jyvKKqY0F5O6
 +Z7qrLJkgndEeKLozdYN5a6KeoEYipsiWdNLO7QP9CDbBV0m1btjcs3nGzGPVDyyq6+P
 vjp7gPQMBae8RWClsU6Ak2ZSpHsE7eUaeCyn0mY4ca56Vig/ZY1qs/54PLoQjYDLCZPs
 KXG5xJg6Tb56d5wCG6LufQs4WguYKL0MtAUgo+FN+XQ81wV9/sRBY2LnVn8AHBi7TP4N
 krYA==
X-Gm-Message-State: AB4q+uHg0o5X0Oeokt7j+6n2QvjIfF3f/XeooL2YkL+FGYvx30fg2S4L
 O6XheiJntSu/ymR5Dk80qOF386N3Z5uz5Dnjd0yXZYTcxceOuJaedq7SGoKpsY7ax1VMfqYoVV6
 iquf6hgcpPghlDLRSmivxEfoXg5knFV3Gg0ExHsGMirGj9KQLvuKb9trI/SZBMT0AhgKOkkx4mR
 pXPvax8DZsaF3LM34uvhVgXM/BDu79zueF2GrQpQhK4vlBgQ==
X-Gm-Gg: AZFdTZcLXL7NYKqqFND2hMO3c8MWEZnG5ofNSO2ySmqPS1KFz2lesL/sbxh0vd0Argk
 WsIOs2MczecDhbIqqlywueJzE60EbxBvBEIYBa/Qugno9z03nxRpoof5DTX1ExroyZCBW1nrsm6
 OXkCmeljQ5tzjmK6yY/jChBqppvcYDg9K/gQRmFSSO5mNGIYElhw3BQChYkA==
X-Received: by 2002:a05:690c:e3c4:b0:8b4:d9ae:5fda with SMTP id
 00721157ae682-8b75ea7acc2mr16137227b3.12.1797024147515; 
 Fri, 11 Dec 2026 13:22:27 -0800 (PST)
X-Received: by 2002:a05:690c:e3c4:b0:8b4:d9ae:5fda with SMTP id
 00721157ae682-8b75ea7acc2mr16137097b3.12.1797024146879; Fri, 11 Dec 2026
 13:22:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Sid Manning <sid.manning@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:21:50 -0600
X-Gm-Features: Aa3M54ovKVULPW5nsQhDouhEaX2TlY6buuDUGPkG5mv3EATvk8kZBODcOC0lGeE
Message-ID: <CAJpW4SUWhZmq8ESjHjV6YRBP+kthQ7aifdDSjABYEnO7-r6jVg@mail.gmail.com>
Subject: target/hexagon: Add info tlb support
To: qemu-devel@nongnu.org
Cc: Brian Cain <brian.cain@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-GUID: mytNIRUBoK8Ov7aRJ8cnIi33NTU8DJ7k
X-Authority-Analysis: v=2.4 cv=fN+sTpae c=1 sm=1 tr=0 ts=6b1c6994 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8 a=aGMwThfaP21J2UC3tFoA:9
 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-ORIG-GUID: mytNIRUBoK8Ov7aRJ8cnIi33NTU8DJ7k
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA4NSBTYWx0ZWRfX/sZA7b2m/iA8
 32bNuj2a90Ka+TH8G+MkbMdbJrZQ2h7/d0B700eFwFEW1ecruJlICI0LxcW+fSlc3jnCoe7hCRV
 k4dtgyULQgSl9xTjeDKvrdzLj4D1ex8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA4NSBTYWx0ZWRfX1xjVFaRwnRwR
 2bdk1wVImpV7Jc69MogRQnCjOTbYEvLT/DEqhogATz+D/MXLvyu0YVNlsg26kSX2y4u0oF2biys
 5wyGNdrvCVRmykLfhe+nSGUiB7Cegy9HK/7iCwEQ0Hh7yUy0FtR9fH1aqKEwxBoAi+5MmyX+5jR
 7kVIJ1fjfvmnezbKWkvB5avyIOk7xvKrHd6tQs3NXqsBZWZoLkmTVxfqekkkmgPYvPgyVXwSu2O
 JoMYEM4ICn0UcWO/F4npys429SgWM3b/5k5qhSk+1qQz97hks9KQp/v2T/BdJRTn7hUcxbboY1O
 UajgN9vf8hoeeysYz98W3nBzCgYM2H39aLBvzMsXielWov3hcrYcL8L+JG2K00XTiUTxlQ++bWt
 TgJBIcPfLDC5ISKSaKhGPqx2imWfccrrDu0bNSfeE0nSRYrfuBOncgZBe8S1QdCeO8aeeI3A1Ti
 Mnsr1u/aKqQqwcQgt7g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_05,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 clxscore=1015 priorityscore=1501 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110085
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=sid.manning@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

    target/hexagon: Add info tlb support

    Expose the TLB contents via the 'info tlb' command.

    Signed-off-by: Sid Manning <sidneym@oss.qualcomm.com>

diff --git a/hmp-commands-info.hx b/hmp-commands-info.hx
index 2695ff04ff..a41f285d18 100644
--- a/hmp-commands-info.hx
+++ b/hmp-commands-info.hx
@@ -193,7 +193,8 @@ ERST
         .help       = "show virtual to physical memory mappings",
         .cmd        = hmp_info_tlb,
         .arch_bitmask = QEMU_ARCH_I386 | QEMU_ARCH_SH4 | QEMU_ARCH_SPARC \
-                        | QEMU_ARCH_PPC | QEMU_ARCH_XTENSA | QEMU_ARCH_M68K,
+                        | QEMU_ARCH_PPC | QEMU_ARCH_XTENSA | QEMU_ARCH_M68K \
+                        | QEMU_ARCH_HEXAGON,
     },

 SRST
diff --git a/target/hexagon/meson.build b/target/hexagon/meson.build
index db65edcba5..c352061c02 100644
--- a/target/hexagon/meson.build
+++ b/target/hexagon/meson.build
@@ -319,6 +319,7 @@ hexagon_softmmu_ss.add(files(
     'hex_interrupts.c',
     'hexswi.c',
     'machine.c',
+    'monitor.c',
     'common-semi-target.c',
 ))

diff --git a/target/hexagon/monitor.c b/target/hexagon/monitor.c
new file mode 100644
index 0000000000..242b12cdc6
--- /dev/null
+++ b/target/hexagon/monitor.c
@@ -0,0 +1,25 @@
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include "qemu/osdep.h"
+#include "cpu.h"
+#include "monitor/monitor.h"
+#include "monitor/hmp.h"
+#include "hex_mmu.h"
+
+#ifdef CONFIG_HMP
+void hmp_info_tlb(MonitorHMP *hmp, const QDict *qdict)
+{
+    CPUArchState *env = monitor_hmp_get_cpu_env(hmp);
+
+    if (!env) {
+        monitor_hmp_printf(hmp, "No CPU available\n");
+        return;
+    }
+
+    hexagon_dump_mmu(hmp, env);
+}
+#endif

