Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3328606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 21:55:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PwoT0cmJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Guwx57sx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY9KW-000842-CN; Mon, 30 Nov 2026 16:54:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY9KS-00083h-7i
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 16:54:32 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY9KP-0000hJ-EF
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 16:54:31 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQMG43186513
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 21:54:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ouChHAA9tfCdd12gaUJ9imI/brkXeJlS96VSWQT2vgI=; b=PwoT0cmJCj/Gz8ml
 Z6iBji0GnKMCXfn2aQlAH5jqtTm8pOc4C0JV3NnSCJAzGwgd8xjvXDugUHLpcUV1
 5Kq69GQKuK8vbL6bFbtfsBxs0on3qOLL6Ulg94v7WVG6/DjBxUftNy25EVEnh4N+
 +zcaMN+KSRdFKW5MjPfw/F3QcGX+a58I1VCtZjxROcg344GzVDzaiz2W9nMTMHW7
 tQ2EYlzLOoIww2h/qwV78VDVdl3RTErDlS3V69tqtS+GZHRUmA0Ps3btAxK6sTf2
 nqOF67p+egEny+fAgLz/hNv6jV/Z5UOPu8HH14FYEJFg68Cbu2hiP7nIANxDG7Zl
 /J3iIg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfud1d-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 21:54:24 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55ca6405c20so197335361cf.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 13:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796075663; x=1796680463; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ouChHAA9tfCdd12gaUJ9imI/brkXeJlS96VSWQT2vgI=;
 b=Guwx57sxeFzvX417BL61h6SOHa7W5Ri8a1WWfKqPpFu2dvdLGp7xbnS10y8Es74h1z
 i0TUIeHsj9oBMeRicB2qdN3tZqi1lgWYxspphQQTk6dWFkS0cedlxtcDOBT8wEK4Bzai
 T64yjO+5WzGMUdLCBVMhgCsWAsVKCMlDFezTu1070y3AOw3M1yba4TTtW6T/GDP+NUEu
 pmnkSXBQEfJGMh00bv9Y79ZECjlFswmRSupVnBVX0c0hok4eUMkAeamqA0GGIqRkW1aT
 8terb9sX38kMzpRrcTa1RX/06oW50hqYMVwVZz7tzVrHE6cGipM/uZfVfRwLu23HPPHn
 ltgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075663; x=1796680463;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ouChHAA9tfCdd12gaUJ9imI/brkXeJlS96VSWQT2vgI=;
 b=mqFPLVu7ck92JrX28qWuOFMFSmmy1PDvTf4J9jzNhFG2OwgxqaHeeXExC/94772M9k
 2wEIbrREaJYZps4LT4Pn9q3lel012irscqL7ARGIeidS+sFg0oqtZA2BmZuOC28IMAVj
 q26OKaTgiU1bbXGMbt1sVFtHaKV/EXsSoQBHso+73cdt4PdOcb9CSuJmxVcXck/tpkBM
 P7eaAKcY0T1znot68X1hitO3vN4pYHhqXwP4FgNOBOzii82fTcYExemuqUUwDuZ46NQM
 nFxUv3pKChX8bMzueNG9m7Hgo7mqluvyLZyEgCGcjh93F52NgfLlnNZaAUKEsbhjOb+f
 RVCg==
X-Gm-Message-State: APuU4Z+PaUz00kbCuQMGhDRr98aW+S0sePIFbfK2nt9lXRtUBmRhs3i/
 F+K9n8NhEci1aO3n8qxF6GiGhodIUy5d/AX/pxDlcKOgppTUQ1c/9NZSkxS00pFGsV1BDjb1qEI
 bVgZ4AxmAHP5XomyhV7XoGv3SGpSaFyJX0QnfIamS/c1U9bqOxiE9XQlW23SmP5SQJQ==
X-Gm-Gg: AZFdTZf72EfD3lm14RrHgXtZqiRVKySNBIXGDJUuJ+hFpTsioUw9I+Doft1gFl2wyPD
 PJSIb7NIIqR46K3fkuHQuTr6LROjIm1j4EnXfZR2WUEIg65sThYph2cCLEnzYmiPWXXxfnZQvsU
 OZIwwobcRL9W6cH+Nbjw/wPzT5xJbjoKNt7tFrYbpSRr9VQfdNB7+EPmemmk8psbmBVOWZYurLY
 uwW3lW7ARUJK/IF4d2vWJcOc22FWORe9N3NSz2uqmCSigXVWQM1Hx/t2pzN7R+JvnHqNPgQ5AfX
 hwG260d4w+zcnpZ/oAB2GYOeuwjkW3ZK+WJSPEqgnlKimnbM2WhBOHqgJ0/jws0VG8Jx4tNPpq0
 OCcwPnit/ZtzWuxI6i/5JBF2EkYzJE+Bt6xEzg0mIbsVglAnnsmBVmUiFK6n0sgZUsGj/CxC97e
 Tk3YXYQ1M6NJsjXQIKvMhcRJQWjEMsYxvlB9N1uiO+
X-Received: by 2002:a05:620a:408b:b0:949:3cfa:8592 with SMTP id
 af79cd13be357-949b35acb46mr6134911585a.17.1796075663373; 
 Mon, 30 Nov 2026 13:54:23 -0800 (PST)
X-Received: by 2002:a05:620a:408b:b0:949:3cfa:8592 with SMTP id
 af79cd13be357-949b35acb46mr6134909485a.17.1796075662818; 
 Mon, 30 Nov 2026 13:54:22 -0800 (PST)
Received: from localhost.localdomain (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbab390cf5sm532057675e9.7.2026.11.30.13.54.22
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 30 Nov 2026 13:54:22 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Subject: [PULL 03/11] hw/sd/sdhci: Treat Software Reset bits as independent
 pulses
Date: Mon, 30 Nov 2026 22:53:52 +0100
Message-ID: <20261130215401.90201-4-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130215401.90201-1-philmd@oss.qualcomm.com>
References: <20261130215401.90201-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4OCBTYWx0ZWRfX+VHhQ31pb8n9
 m9jYL1kwRoepKc+RalW+X816VzxG4ioC8vp6VQ4oCzzSqdS2H+l0faemhoO+sMMMkliFD2139aM
 +gexJBGcnNWzcfyUU15Q6FVS3T9LBSU=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0df090 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=p0WdMEafAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8
 a=E3Kq4i6MJonbbSQa9EIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: -EuI2oKwfZEK2249ZpxVKIDR4EZ1ya3W
X-Proofpoint-GUID: -EuI2oKwfZEK2249ZpxVKIDR4EZ1ya3W
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4OCBTYWx0ZWRfX/NcihQg0vbO5
 kgaEPTKsaEtNP6y1ugj8RXWcxQLS8NlkOsvdzKQ+9UyPCkkVcdbiH7IVGJLHkew0ZEgDq5ulBAJ
 V0TWNmswDDb3bYEoPFykHfO+fbYS+V9usRETdL01Bg1tsi7sZwlVatx2iri4ChQV/LQwAXqvKbx
 4ksbjG8+i0e5F1TpmMnEphxEhA1+Cmj9Av7nCzVsetmmvghivQHdQpkrDLq8Gu/t+lSxSBBYtmI
 js4pEt2uvqide0hc1nitZz+zU35eb9RO/oE3PGvgRc5x0Og9rd5x4qAg/8c62lZ/NVMNeg0a2S8
 2O3slvMIZojWisBlXpxAEutYIfiJDnZE2pjxPR2Hz9yijX+ODnfeU+powCfs0k99g8X3cTc062e
 BDM6ZrOGPDouBZHujmV0gS1nnvj0Kp5R2VXSgWks9SEmn86xpxIcRSE0xbcfIWy9LQWO6xpsG10
 a9aQ28XoGXZgOAlCv7Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300088
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Writing Reset CMD and Reset DAT together (0x06) reset
nothing, as the register was matched against exact values.

Apply each bit independently. Reset For All still resets
everything (SD Host Controller v1.00, section 2.2.16).

Update the IRQ line after reset, since clearing Normal
Interrupt Status bits may deassert it.

Reported-by: Karl Mehltretter <kmehltretter@gmail.com>
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4745
Fixes: d7dfca0807a0 ("hw/sdhci: introduce standard SD host controller")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Message-ID: <20261124073406.87537-4-philmd@oss.qualcomm.com>
---
 hw/sd/sdhci.c | 39 ++++++++++++++++++++-------------------
 1 file changed, 20 insertions(+), 19 deletions(-)

diff --git a/hw/sd/sdhci.c b/hw/sd/sdhci.c
index 695de6448f89..9bdc898e7f54 100644
--- a/hw/sd/sdhci.c
+++ b/hw/sd/sdhci.c
@@ -1237,27 +1237,28 @@ static inline void sdhci_blkgap_write(SDHCIState *s, uint8_t value)
 
 static inline void sdhci_reset_write(SDHCIState *s, uint8_t value)
 {
-    switch (value) {
-    case SDHC_RESET_ALL:
+    /* Each bit is an independent reset; Reset All clears CMD and DAT too */
+    if (value & SDHC_RESET_ALL) {
         sdhci_reset(s);
-        break;
-    case SDHC_RESET_CMD:
-        s->prnsts &= ~SDHC_CMD_INHIBIT;
-        s->norintsts &= ~SDHC_NIS_CMDCMP;
-        break;
-    case SDHC_RESET_DATA:
-        timer_del(s->transfer_timer);
-        s->data_count = 0;
-        s->prnsts &= ~(SDHC_SPACE_AVAILABLE | SDHC_DATA_AVAILABLE |
-                SDHC_DOING_READ | SDHC_DOING_WRITE |
-                SDHC_DATA_INHIBIT | SDHC_DAT_LINE_ACTIVE);
-        s->blkgap &= ~(SDHC_STOP_AT_GAP_REQ | SDHC_CONTINUE_REQ);
-        s->stopped_state = sdhc_not_stopped;
-        s->sdma_boundary_paused = false;
-        s->norintsts &= ~(SDHC_NIS_WBUFRDY | SDHC_NIS_RBUFRDY |
-                SDHC_NIS_DMA | SDHC_NIS_TRSCMP | SDHC_NIS_BLKGAP);
-        break;
+    } else {
+        if (value & SDHC_RESET_CMD) {
+            s->prnsts &= ~SDHC_CMD_INHIBIT;
+            s->norintsts &= ~SDHC_NIS_CMDCMP;
+        }
+        if (value & SDHC_RESET_DATA) {
+            timer_del(s->transfer_timer);
+            s->data_count = 0;
+            s->prnsts &= ~(SDHC_SPACE_AVAILABLE | SDHC_DATA_AVAILABLE |
+                    SDHC_DOING_READ | SDHC_DOING_WRITE |
+                    SDHC_DATA_INHIBIT | SDHC_DAT_LINE_ACTIVE);
+            s->blkgap &= ~(SDHC_STOP_AT_GAP_REQ | SDHC_CONTINUE_REQ);
+            s->stopped_state = sdhc_not_stopped;
+            s->sdma_boundary_paused = false;
+            s->norintsts &= ~(SDHC_NIS_WBUFRDY | SDHC_NIS_RBUFRDY |
+                    SDHC_NIS_DMA | SDHC_NIS_TRSCMP | SDHC_NIS_BLKGAP);
+        }
     }
+    sdhci_update_irq(s);
 }
 
 static void
-- 
2.55.0


