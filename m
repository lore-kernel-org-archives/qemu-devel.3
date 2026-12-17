Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22DDB606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:52:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BoUxcXZs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EiAXwlWO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKK4-0001we-SV; Thu, 17 Dec 2026 17:51:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeIrM-0004BZ-4T
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:19:02 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeIr5-00088O-L6
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:17:44 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHJm186417581
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 21:17:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 lHjjT58FNv+9A1Lkcdj+9mqOUEGfcuwoLvJOWda+mvQ=; b=BoUxcXZsu5yUe/NY
 +YwR7df44+19mP/qtqakicc7Zz/3QzywRgd/ac+ifCntFeo5E6g2cM5WUMVZRve4
 N2ViyYJ81/ItKBVkhxMHFR6Aoxm+PAydJarRLfEl6RZP2Qm8u0KxWKAMeiPIWNvi
 J2w8nMBIXWV/+qjzZH3s5vYBUsIZjnMEtZ4s013S5jfQyX00+ivpoAt79nPBisoy
 IynuNRr01mvhvUO/vaRi99v/ijtxFwJ7oK9Q8mm1QEJKRZx4Cys1IjOjaY/WV2Ga
 6hqYNJLXQ+JDQ6qMMALWqMpcnyQnHiQm830CKzHIlu6jNPssuR4YomA36r2UyxYL
 LL1X9A==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com
 [209.85.221.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7a8g2w-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 21:17:29 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id
 71dfb90a1353d-5f033ea9894so423466e0c.0
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 13:17:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797542249; x=1798147049; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=lHjjT58FNv+9A1Lkcdj+9mqOUEGfcuwoLvJOWda+mvQ=;
 b=EiAXwlWOAmTO4ok8BOkRKE+RBcxgqPw+lLd8DWLtujRjk0zai+o58Q1YFuPGOJQoRN
 vr7NWSagUvKvuV1UEMeOm/52kIS1u+REUNge0/35I0I9BAT47v1gm7v0V/nmls9DcR9s
 3rjQJJxDzb/7jbAfHoD5DLtdmjbGKbTgOPJdpfKK6WpPSDFnMm2W/lmHTxis+OdMTq8A
 XxeP6Uj9DHTXcFmoKnRPyQL76drtCKYAshYRAOiZ/dtLOwSF8qW50jEfHlgUGih6LZVP
 P2SGLkfQbD9kOpMrVyqXXcQE1i6HxRpE+zBsFYnnmP+EPS2HcVWz8qNNZS/LjjkBy4qS
 UaHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797542249; x=1798147049;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lHjjT58FNv+9A1Lkcdj+9mqOUEGfcuwoLvJOWda+mvQ=;
 b=EKVR8fKHOt+bBGz5la6hzSbhCOTgk+Neez+D8L1M+5CipySB00rYyrTEj+qLvoJC+a
 QcoB05+/EiZCdBJbLjwmFL7u9Q5J5FsfS3iKxOaAAwmYoC//h3CzmbvfIgwYFhZq1u/t
 6hcYZgxmcYUwnxX2N1kWqWi4t61Bj6v9rMdv99+PEBb+Njb5kh1JHXkjzfrISBsyGYPb
 HNI3GsUzWrvhS7cR3yP2cpOhg1iLYaA3koXDzIuW7hpPlZA4ihqpjmdjW676Hx8VUC5p
 /RJDc0uzCqfMd+7A1EuSrzQbEqCUbzmHS6fhVm4ettqOgI2Staom5DP2HKXESzQ3D/ft
 53RA==
X-Gm-Message-State: AB4q+uG33NyKdIQSqd8f51rtPyox5RriEXMLjJETvDRdIY31tVc1yNn3
 DzPp+8P0OYu+uzh49XBgZhP6ZGrcjcnwd6xNRw4+WKs2hHm9t7OWBcnAQH2IPhj8iLszUJZcLDF
 CGsfbb2jAnaC9THOulOPD2peuUQvnDlkqGhntTEIDDQ9CyAPpFzJUCBMloUeZlcYZ7ak8
X-Gm-Gg: AZFdTZeR1NvOOLsmGGTPDSANQnGLQqwbJHS4E5ju2PjOSizY2LqC5j+cPAMXPbtwGG9
 ownoOz5ztN3urZE1iD7crn73SPWy+z9GWAaF+FlIPXROFcfPtvuf0XJORzzBYeuTyiCJSg1u9/+
 huGq+50Qb8oSSW3+AGb0N7SJAUNzkYJSEG6l9jCv7OkBD/Mvmrz1AR1ZI/AQft2H8RAOusLQTFO
 9BzZRLej2a+exKVx9o7Lyvb9S9ZYQS5E/b4Mz5JMHuGe+ZHCN8GVThNW8fh25GgsRu68F7aIr49
 5Wu3D4sKd0e91M8K94QZSDjK5W10bXENmkIrKF+asGrz7S2ZigL1W7FR4wUMiudrOJlKMzAiweF
 CqgQjLCAtyIYm2OosSz3Alh8XibojgJ51Ymdz/VFuvyTwuIvdr3IKIxI3Bmo2Dhpj/GTwOwMmw7
 32lTz5iv7FQGpSZZUXk9+sgKbg
X-Received: by 2002:a05:6122:4d1c:b0:5f0:52d8:1b69 with SMTP id
 71dfb90a1353d-5f1bfbc744fmr1788698e0c.23.1797542249117; 
 Thu, 17 Dec 2026 13:17:29 -0800 (PST)
X-Received: by 2002:a05:6122:4d1c:b0:5f0:52d8:1b69 with SMTP id
 71dfb90a1353d-5f1bfbc744fmr1788673e0c.23.1797542248563; 
 Thu, 17 Dec 2026 13:17:28 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ec0ebf1df6sm6399331f8f.56.2026.12.17.13.17.27
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 17 Dec 2026 13:17:27 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org, Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: linux-cxl@vger.kernel.org, Anisa Su <anisa.su@samsung.com>,
 Jonathan Cameron <jic23@kernel.org>, "Michael S. Tsirkin" <mst@redhat.com>,
 Junjie Cao <junjie.cao@linux.dev>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 2/3] hw/cxl: Protect PERST# assert state with its lock
Date: Thu, 17 Dec 2026 22:17:10 +0100
Message-ID: <20261217211711.70009-3-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217211711.70009-1-philmd@oss.qualcomm.com>
References: <20261217211711.70009-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b245169 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=vrSpsw0W1PnyVgoIx9YA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4NCBTYWx0ZWRfX7FFdqTtmTbJd
 I0cSfjwTvIwtlGsaQII1sgGUUFUTOBvRwwVhoGJOJ6eHsspmf2hw1wdXikc8F78RPC2aJxDyhYC
 fzPLZUbn3ZdWtZW1+r6N30gxfatjQqE=
X-Proofpoint-GUID: DlNHDxKRtM9LiOfzptgZDJu4uJ1Gtca4
X-Proofpoint-ORIG-GUID: DlNHDxKRtM9LiOfzptgZDJu4uJ1Gtca4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4NCBTYWx0ZWRfX3qHy8dUqfkMo
 j468oXxTfl+co/W/2mnxo2BnD65fH05gNw0dXxIt/Gl9JoeN6pbVT5PagBt2+fxHqwUfrHan4Wf
 INIjcVL3DFRPfBwKJ5Hp0VuK78iVt7WkX1gw54o2d8UMM/JoEibUr9WIOpx9PADLEZPDcJOeg/W
 91jv1jcpd/3YiSRkXobYpNr2fnJ6u3+6EkqdqtK2RbiMsHfkkQuvBxyvCc4/H0Cs/9fAvAVcBgt
 Ytx8Av54qoomIQhXKslYMdSCDF0ozToxgiYqxU8gyNln2iTsrT8rCPl8lraiuGxzOYDRpQpJCLn
 mhHkNgOTXdCxyVYka1JkqJs+mhWbIYB9mhxURoDtORCsz5p6ZaZ2lEcSC4gGQgm1WschzVmAGTF
 SFzSEF/u4aKhlKQDQYi5TYUj+V99JcFiZsM/YFqSBXIe2oGqpfaO2nU/CMI1A/3+V90gfzpvwOn
 ypnqo/pzzWKGNxzdzHw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170084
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

bg_assertcb() updates issued_assert_perst and asrt_time
without perst->lock, while the Physical Port Control path
accesses them, and checks cxl_perst_asserted() before taking
the lock.

By code reading (not reproduced): two concurrent asserts can
both pass the check and start two threads; a thread can set
issued_assert_perst after a deassert cleared it;
and "while (perst->asrt_time--)" wraps asrt_time to UINT64_MAX
on exit.

Hold perst->lock around the state checks in assert, deassert
and cold-reset, and around each step of the thread. The thread
never takes the BQL, so no lock-order inversion.

Document that 'caller-must-hold' contract.

Fixes: 6e1410fdcf70 ("hw/cxl: Add Physical Port Control FMAPI Command")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 include/hw/cxl/cxl_port.h  |  9 +++++++++
 hw/cxl/cxl-mailbox-utils.c | 24 ++++++++++++++++--------
 2 files changed, 25 insertions(+), 8 deletions(-)

diff --git a/include/hw/cxl/cxl_port.h b/include/hw/cxl/cxl_port.h
index fb2e22a9f2ae..a2184760e3cb 100644
--- a/include/hw/cxl/cxl_port.h
+++ b/include/hw/cxl/cxl_port.h
@@ -65,6 +65,15 @@ typedef struct CXLPhyPortPerst {
 
 void cxl_init_physical_port_control(CXLPhyPortPerst *perst);
 
+/**
+ * cxl_perst_asserted() - Tell whether PERST# is asserted
+ * @perst: The port's PERST# state. Must be a valid, non-NULL pointer.
+ *
+ * The caller must hold @perst->lock, as the assert thread also updates
+ * the state.
+ *
+ * Returns: %true if PERST# is asserted or an assert is in progress.
+ */
 static inline bool cxl_perst_asserted(CXLPhyPortPerst *perst)
 {
     return perst->issued_assert_perst || perst->asrt_time < ASSERT_WAIT_TIME_MS;
diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
index fe7fa332c003..2098af0c035b 100644
--- a/hw/cxl/cxl-mailbox-utils.c
+++ b/hw/cxl/cxl-mailbox-utils.c
@@ -722,20 +722,26 @@ static void *bg_assertcb(void *opaque)
     CXLPhyPortPerst *perst = opaque;
 
     /* holding reset phase for 100ms */
-    while (perst->asrt_time--) {
+    for (;;) {
+        {
+            QEMU_LOCK_GUARD(&perst->lock);
+            if (!perst->asrt_time) {
+                perst->issued_assert_perst = true;
+                return NULL;
+            }
+            perst->asrt_time--;
+        }
         usleep(1000);
     }
-    perst->issued_assert_perst = true;
-    return NULL;
 }
 
 static CXLRetCode cxl_deassert_perst(Object *obj, CXLPhyPortPerst *perst)
 {
+    QEMU_LOCK_GUARD(&perst->lock);
     if (!perst->issued_assert_perst) {
         return CXL_MBOX_INTERNAL_ERROR;
     }
 
-    QEMU_LOCK_GUARD(&perst->lock);
     resettable_release_reset(obj, RESET_TYPE_COLD);
     perst->issued_assert_perst = false;
     perst->asrt_time = ASSERT_WAIT_TIME_MS;
@@ -745,11 +751,11 @@ static CXLRetCode cxl_deassert_perst(Object *obj, CXLPhyPortPerst *perst)
 
 static CXLRetCode cxl_assert_perst(Object *obj, CXLPhyPortPerst *perst)
 {
+    QEMU_LOCK_GUARD(&perst->lock);
     if (cxl_perst_asserted(perst)) {
         return CXL_MBOX_INTERNAL_ERROR;
     }
 
-    QEMU_LOCK_GUARD(&perst->lock);
     resettable_assert_reset(obj, RESET_TYPE_COLD);
     qemu_thread_create(&perst->asrt_thread, "assert_thread", bg_assertcb,
                        perst, QEMU_THREAD_DETACHED);
@@ -814,9 +820,11 @@ static CXLRetCode cmd_physical_port_control(const struct cxl_cmd *cmd,
             return CXL_MBOX_INVALID_INPUT;
         }
 
-        if (perst->issued_assert_perst ||
-            perst->asrt_time < ASSERT_WAIT_TIME_MS) {
-            return CXL_MBOX_INTERNAL_ERROR;
+        {
+            QEMU_LOCK_GUARD(&perst->lock);
+            if (cxl_perst_asserted(perst)) {
+                return CXL_MBOX_INTERNAL_ERROR;
+            }
         }
         device_cold_reset(&dev->qdev);
         return CXL_MBOX_SUCCESS;
-- 
2.55.0


