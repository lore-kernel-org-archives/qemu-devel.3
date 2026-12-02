Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15604606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:02:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CXDVOpMq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYqVg-0005N5-90; Wed, 02 Dec 2026 15:01:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zycai@linux.ibm.com>)
 id 1xYqVU-0005KM-G3; Wed, 02 Dec 2026 15:00:56 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zycai@linux.ibm.com>)
 id 1xYqVS-0000UT-RB; Wed, 02 Dec 2026 15:00:48 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2J5bZx3879615; Wed, 2 Dec 2026 20:00:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=SqqqfAvL0Q06BtaUP
 LdIJ7ZpAo2ms9Mbg1lJuyMwmq0=; b=CXDVOpMqckfoZsIiVUTEP3fxI8sSWrqP6
 1k20romBHI6uzJXznveoHldHFJ18MbHdxm1BoA1ubCs7jyikPB+12Dk9zi2UepzL
 vQ10JrpUttspD+8qlaR8hQBIynQpodlePxLrW4oOJB8UOxeO3Ue3uT99Iflgu7Hl
 5UGxeBRk7uAXdJLbJGeVzmBs0MnCMuxsbMpZ9kZGikjKo12fpMfbYrKx/wcGxaXt
 22jQKNgIDSua0RypwMg4sj7hFih9UOBHK8TINRUguipK3l6Qw6Y+7U2sM1tvzGdY
 jpHZfqhapgyiZor1lpk6zOLcXuyYAtCjzU+EuZwx4teBZJo4c46fA==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmtbphj-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 02 Dec 2026 20:00:42 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2J4Kwi799530; Wed, 2 Dec 2026 20:00:41 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j9u5fxqdx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 02 Dec 2026 20:00:41 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B2K0eqG13632156
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 2 Dec 2026 20:00:40 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E933A58043;
 Wed,  2 Dec 2026 20:00:39 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E9D3658059;
 Wed,  2 Dec 2026 20:00:38 +0000 (GMT)
Received: from fedora-workstation.ibmuc.com (unknown [9.61.19.152])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed,  2 Dec 2026 20:00:38 +0000 (GMT)
From: Zhuoying Cai <zycai@linux.ibm.com>
To: qemu-s390x@nongnu.org, qemu-devel@nongnu.org
Cc: jrossi@linux.ibm.com, zycai@linux.ibm.com, borntraeger@linux.ibm.com,
 jdaley@linux.ibm.com, pasic@linux.ibm.com, farman@linux.ibm.com,
 mjrosato@linux.ibm.com, richard.henderson@linaro.org,
 iii@linux.ibm.com, david@kernel.org, cohuck@redhat.com,
 walling@linux.ibm.com, jjherne@linux.ibm.com
Subject: [PATCH v1 4/4] s390/ipl: Validate boot mode consistency across
 migration
Date: Wed,  2 Dec 2026 15:00:28 -0500
Message-ID: <20261202200028.81527-5-zycai@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202200028.81527-1-zycai@linux.ibm.com>
References: <20261202200028.81527-1-zycai@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: eIGCwrxyCOLmxMXeYc3I7xH15iype_e8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3OCBTYWx0ZWRfX6U3Zmu+0Nwr0
 Zj6n6zhEbvH+A43r6ZzUdB5ZNkR3bqR5c+pXlaXzs+UnzMUbVmncOIVsz9IXmKcIVstdfs5jmiV
 WQNgCF2aKzuvLuikT/o9i9TyJdBmrr9DHlAMPc+x5yO8wIw79cN/vZvQrGXNenNnUmky4wbZhDk
 zNTWsyhS0Dbvd7k98xobqVQ7Lt25ZmvnN5oWsZKZcISOIcu8SbOEABYLV1ilDssLJ8qMvE7o0Dv
 1YTZMWBRz4LVM5tJIXI8o+llSKBWQIC0+I2xA+VSbj/UiNW0cfLNw6Bg+AW+81GAyW57D2E1t88
 u/RIsm/DTzpKd7Vndj/KBydS0kgIzo2+MxG1iqe9NTnyXGPaogELzAK1GXUZJaRG+vnznr53Khn
 mhFdKsymR55027qSUZz4wlLcUSLNIgimI4SSBFrqHzR+aXGXl0k85+YLbei+U1VZtoAFoHw5Rth
 HOIAGlgG6xiOT2eTP0w==
X-Proofpoint-GUID: eIGCwrxyCOLmxMXeYc3I7xH15iype_e8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3OCBTYWx0ZWRfX123DfRIcVIOK
 +3Cn7cRHJ+aP+AYKh8/tEnreLp7JIMnwwETOgOaJolT2BQ1q15hPfFu4L/En2LaoDu1WSPLdEmR
 BerQjPeHPUzHrDIsUAp6UMkczJ0tp/I=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b1078ea cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=UgSk5ib6hxHPELc6edYA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020078
Received-SPF: pass client-ip=148.163.156.1; envelope-from=zycai@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enforce matching boot modes between source and destination during migration.
Check the mode before validating certificates and in a new post_load hook
to catch mismatches even when no certificates are sent.

Signed-off-by: Zhuoying Cai <zycai@linux.ibm.com>
---
 hw/s390x/ipl.c | 36 ++++++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/hw/s390x/ipl.c b/hw/s390x/ipl.c
index a6c272755d..0274ae4cc1 100644
--- a/hw/s390x/ipl.c
+++ b/hw/s390x/ipl.c
@@ -89,6 +89,23 @@ static const VMStateDescription vmstate_iplb = {
 
 static bool s390_secure_boot_enabled(void);
 
+static bool s390_validate_boot_mode(const S390IPLState *ipl, Error **errp)
+{
+    bool src = ipl->iplb_valid &&
+               (ipl->iplb.hdr_flags & DIAG308_IPIB_FLAGS_SIPL) != 0;
+    bool dst = s390_secure_boot_enabled();
+
+    if (src != dst) {
+        error_setg(errp,
+                   "Secure IPL migration blocked: boot mode mismatch "
+                   "(source=%s, destination=%s)",
+                   src ? "on" : "off", dst ? "on" : "off");
+        return false;
+    }
+
+    return true;
+}
+
 static bool load_ipl_cert_store(QEMUFile *f, void *pv, size_t size,
                                 const VMStateField *field, Error **errp)
 {
@@ -99,6 +116,10 @@ static bool load_ipl_cert_store(QEMUFile *f, void *pv, size_t size,
     char ascii_name[CERT_NAME_MAX_LEN + 1];
     int idx;
 
+    if (!s390_validate_boot_mode(ipl, errp)) {
+        return false;
+    }
+
     count = qemu_get_be16(f);
 
     for (uint16_t i = 0; i < count; i++) {
@@ -182,10 +203,25 @@ static const VMStateDescription vmstate_ipl_cert_store = {
     }
 };
 
+static int ipl_post_load(void *opaque, int version_id)
+{
+    S390IPLState *ipl = opaque;
+    Error *err = NULL;
+
+    /* Runs on all migrations, including when no certs were used */
+    if (!s390_validate_boot_mode(ipl, &err)) {
+        error_report_err(err);
+        return -EINVAL;
+    }
+
+    return 0;
+}
+
 static const VMStateDescription vmstate_ipl = {
     .name = "ipl",
     .version_id = 0,
     .minimum_version_id = 0,
+    .post_load = ipl_post_load,
     .fields = (const VMStateField[]) {
         VMSTATE_UINT64(compat_start_addr, S390IPLState),
         VMSTATE_UINT64(compat_bios_start_addr, S390IPLState),
-- 
2.56.1


