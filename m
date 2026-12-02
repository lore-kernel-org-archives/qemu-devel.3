Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1888E606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=n3OwrQwC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYqVe-0005M7-Bf; Wed, 02 Dec 2026 15:00:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zycai@linux.ibm.com>)
 id 1xYqVS-0005Jx-Ul; Wed, 02 Dec 2026 15:00:47 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zycai@linux.ibm.com>)
 id 1xYqVQ-0000U8-T4; Wed, 02 Dec 2026 15:00:46 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2J4fbm3878559; Wed, 2 Dec 2026 20:00:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=Dssx7Atcuevvfp+i8
 V2M6Ek8P5g1VR8OkPXmRYuj6iw=; b=n3OwrQwCcPc3JKK/gcEiFvXciB1BTa8Pz
 xgiMYTU8JqdEbNgfXWpyTs0cHxnWdapmpQjGn2Ono85FIPol1KVc9T6/zYgsZA2G
 RdyvXbj28Wijsv2wbEMHa6rxv6Kr6etilqO/qnNPNP0FaCCNiY6/VNiZQC67PuTZ
 U/EI60d7sEB1D4Pjv6306n3ULWnAJWCwmF0nDsggQpmCmLrQweR/OP8+yW5o0FtU
 4Ijto6GIws4an0mu/09oiSKT1FStMW6jBfrQCm6Qn82JeTEKIn02JoIo94tsoZB7
 AY4+t1TEpMqImTvuuA9GXUUcLAcvEtv6d4dG4HXJkqYYhWp1SzPlA==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmtbphe-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 02 Dec 2026 20:00:40 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2J4Kwh799530; Wed, 2 Dec 2026 20:00:40 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j9u5fxqdp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 02 Dec 2026 20:00:40 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B2K0cmY26280624
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 2 Dec 2026 20:00:39 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C73675805E;
 Wed,  2 Dec 2026 20:00:38 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C1E4B5805D;
 Wed,  2 Dec 2026 20:00:37 +0000 (GMT)
Received: from fedora-workstation.ibmuc.com (unknown [9.61.19.152])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed,  2 Dec 2026 20:00:37 +0000 (GMT)
From: Zhuoying Cai <zycai@linux.ibm.com>
To: qemu-s390x@nongnu.org, qemu-devel@nongnu.org
Cc: jrossi@linux.ibm.com, zycai@linux.ibm.com, borntraeger@linux.ibm.com,
 jdaley@linux.ibm.com, pasic@linux.ibm.com, farman@linux.ibm.com,
 mjrosato@linux.ibm.com, richard.henderson@linaro.org,
 iii@linux.ibm.com, david@kernel.org, cohuck@redhat.com,
 walling@linux.ibm.com, jjherne@linux.ibm.com
Subject: [PATCH v1 3/4] s390/ipl: Validate boot certificates during migration
Date: Wed,  2 Dec 2026 15:00:27 -0500
Message-ID: <20261202200028.81527-4-zycai@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202200028.81527-1-zycai@linux.ibm.com>
References: <20261202200028.81527-1-zycai@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: eCCwvWFuFvSATEGR6dYab3kXQgTPC19a
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3OCBTYWx0ZWRfX4GtAY72AI9ih
 XwWWpWUam/ZVsUgzuX53DDXUdQ7dBgHbBXo9IdZynOCS1bXzyH87Gmhrj/3tAmk+S5hAB2aLruO
 alksoQN3IcOiGGlqamQ8xYjYwaRT77VlWJt/4DnXAbkT6yLRlRSuqsjPWu2TxHHfObTwBPKCI1v
 mjdgcIfmmjNJnHTq15w8slbazTHyk+akLOO6Vc2VMXdtSHtISvPkaEgcouSmY1yMFmdogIqM4PA
 4FwYzG7FDxJQFpwLsQ+39R1nXyfzGOm1GXRRCvv9nzzSmCxRKLuEc1sRH9Ay2WV09fkkh4Z04gy
 7/PGgsiLheL+4hsqrjwo+q7WJ8zasgJzwPGhOyBX8IU88Af9G9SDl7Vz1bqpKwqrR0qS7AZzv/o
 Ba1OEoD0B0DcpbcZxz2AEMc5YM7JpwQSWplqZQdM3FZj47Eh4zfqOKnLqmpedCEOwX9I7Jlg0je
 WSvwaTgNdpx0/+5PdfA==
X-Proofpoint-GUID: eCCwvWFuFvSATEGR6dYab3kXQgTPC19a
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3OCBTYWx0ZWRfX3aaFYkUGJYNU
 WZaxpUymXsMZvyy+NNpT4Au4VuEfQZRpC+i9/1nKJJwIaEXVkVOgzqz1dIZDCKD7b7bTWKwkC8J
 MZN89YIZq3XFzatbQTJpHTdcHpc/l+o=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b1078e8 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=hYu8A0rAnfSi-SuPrBkA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1011 spamscore=0 priorityscore=1501 bulkscore=0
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

Add a VMState subsection that serializes the name and SHA-256
fingerprint of each certificate used during verification on source.
The destination validates them against its local certificate store.

In secure boot mode migration is aborted if any certificate is missing;
in audit mode a warning is issued and migration continues.

Move certificate store initialization to s390_ipl_realize() so it is
available before migration state is loaded.

Signed-off-by: Zhuoying Cai <zycai@linux.ibm.com>
---
 hw/s390x/cert-store.c |  34 ++++++++++++++
 hw/s390x/cert-store.h |   3 ++
 hw/s390x/ipl.c        | 107 ++++++++++++++++++++++++++++++++++++++++--
 3 files changed, 141 insertions(+), 3 deletions(-)

diff --git a/hw/s390x/cert-store.c b/hw/s390x/cert-store.c
index d07405b1dd..9b3cd29bd8 100644
--- a/hw/s390x/cert-store.c
+++ b/hw/s390x/cert-store.c
@@ -267,3 +267,37 @@ void s390_ipl_cert_store_reset(S390IPLCertificateStore *cert_store)
         cert_store->certs[i].used = false;
     }
 }
+
+uint16_t s390_ipl_cert_store_used_count(const S390IPLCertificateStore *cert_store)
+{
+    uint16_t count = 0;
+
+    if (!cert_store) {
+        return 0;
+    }
+
+    for (int i = 0; i < cert_store->count; i++) {
+        if (cert_store->certs[i].used) {
+            count++;
+        }
+    }
+
+    return count;
+}
+
+int s390_ipl_cert_store_find_fingerprint(const S390IPLCertificateStore *cert_store,
+                                         const uint8_t *fingerprint)
+{
+    if (!cert_store) {
+        return -1;
+    }
+
+    for (int i = 0; i < cert_store->count; i++) {
+        if (memcmp(cert_store->certs[i].fingerprint, fingerprint,
+                   QCRYPTO_HASH_DIGEST_LEN_SHA256) == 0) {
+            return i;
+        }
+    }
+
+    return -1;
+}
diff --git a/hw/s390x/cert-store.h b/hw/s390x/cert-store.h
index 658bae8a5f..17b637b47e 100644
--- a/hw/s390x/cert-store.h
+++ b/hw/s390x/cert-store.h
@@ -37,5 +37,8 @@ typedef struct S390IPLCertificateStore S390IPLCertificateStore;
 
 void s390_ipl_create_cert_store(S390IPLCertificateStore *cert_store);
 void s390_ipl_cert_store_reset(S390IPLCertificateStore *cert_store);
+uint16_t s390_ipl_cert_store_used_count(const S390IPLCertificateStore *cert_store);
+int s390_ipl_cert_store_find_fingerprint(const S390IPLCertificateStore *cert_store,
+                                         const uint8_t *fingerprint);
 
 #endif
diff --git a/hw/s390x/ipl.c b/hw/s390x/ipl.c
index 5dce0f1270..a6c272755d 100644
--- a/hw/s390x/ipl.c
+++ b/hw/s390x/ipl.c
@@ -39,6 +39,8 @@
 #include "qemu/ctype.h"
 #include "standard-headers/linux/virtio_ids.h"
 #include "cert-store.h"
+#include "migration/qemu-file-types.h"
+#include "migration/vmstate.h"
 
 #define KERN_IMAGE_START                0x010000UL
 #define LINUX_MAGIC_ADDR                0x010008UL
@@ -85,6 +87,101 @@ static const VMStateDescription vmstate_iplb = {
     }
 };
 
+static bool s390_secure_boot_enabled(void);
+
+static bool load_ipl_cert_store(QEMUFile *f, void *pv, size_t size,
+                                const VMStateField *field, Error **errp)
+{
+    S390IPLState *ipl = pv;
+    uint16_t count;
+    uint8_t ebcdic_name[CERT_NAME_MAX_LEN];
+    uint8_t fp[QCRYPTO_HASH_DIGEST_LEN_SHA256];
+    char ascii_name[CERT_NAME_MAX_LEN + 1];
+    int idx;
+
+    count = qemu_get_be16(f);
+
+    for (uint16_t i = 0; i < count; i++) {
+        qemu_get_buffer(f, ebcdic_name, CERT_NAME_MAX_LEN);
+        qemu_get_buffer(f, fp, QCRYPTO_HASH_DIGEST_LEN_SHA256);
+
+        idx = s390_ipl_cert_store_find_fingerprint(&ipl->cert_store, fp);
+        if (idx >= 0) {
+            ipl->cert_store.certs[idx].used = true;
+            continue;
+        }
+
+        /* convert EBCDIC name back to ASCII and null-terminate */
+        ascii_put((uint8_t *)ascii_name, (char *)ebcdic_name, CERT_NAME_MAX_LEN);
+        ascii_name[CERT_NAME_MAX_LEN] = '\0';
+
+        /* strip right-padded spaces */
+        g_strstrip(ascii_name);
+
+        if (s390_secure_boot_enabled()) {
+            error_setg(errp,
+                       "Secure IPL migration blocked: destination host lacks an "
+                       "identical boot certificate for '%s'", ascii_name);
+            return false;
+        }
+
+        warn_report("Secure IPL migration: destination host lacks boot "
+                    "certificate for '%s' in Audit Mode", ascii_name);
+    }
+
+    return true;
+}
+
+static bool save_ipl_cert_store(QEMUFile *f, void *pv, size_t size,
+                                const VMStateField *field, JSONWriter *vmdesc,
+                                Error **errp)
+{
+    S390IPLState *ipl = pv;
+    uint16_t used_count;
+
+    used_count = s390_ipl_cert_store_used_count(&ipl->cert_store);
+
+    qemu_put_be16(f, used_count);
+    for (int i = 0; i < ipl->cert_store.count; i++) {
+        if (ipl->cert_store.certs[i].used) {
+            /* write the certificate name and SHA256 fingerprint */
+            qemu_put_buffer(f, ipl->cert_store.certs[i].name, CERT_NAME_MAX_LEN);
+            qemu_put_buffer(f, ipl->cert_store.certs[i].fingerprint,
+                            QCRYPTO_HASH_DIGEST_LEN_SHA256);
+        }
+    }
+
+    return true;
+}
+
+static const VMStateInfo vmstate_info_ipl_cert_store = {
+    .name = "ipl_cert_store",
+    .load  = load_ipl_cert_store,
+    .save  = save_ipl_cert_store,
+};
+
+static bool ipl_cert_store_needed(void *opaque)
+{
+    S390IPLState *ipl = opaque;
+
+    return s390_ipl_cert_store_used_count(&ipl->cert_store) > 0;
+}
+
+static const VMStateDescription vmstate_ipl_cert_store = {
+    .name = "ipl/cert_store",
+    .version_id = 1,
+    .minimum_version_id = 1,
+    .needed = ipl_cert_store_needed,
+    .fields = (const VMStateField[]) {
+        {
+            .name  = "cert_fingerprints",
+            .info  = &vmstate_info_ipl_cert_store,
+            .flags = VMS_SINGLE | VMS_NO_STATE,
+        },
+        VMSTATE_END_OF_LIST()
+    }
+};
+
 static const VMStateDescription vmstate_ipl = {
     .name = "ipl",
     .version_id = 0,
@@ -98,7 +195,11 @@ static const VMStateDescription vmstate_ipl = {
         VMSTATE_UINT8(ssid, S390IPLState),
         VMSTATE_UINT16(devno, S390IPLState),
         VMSTATE_END_OF_LIST()
-     }
+     },
+    .subsections = (const VMStateDescription * const []) {
+        &vmstate_ipl_cert_store,
+        NULL
+    }
 };
 
 static S390IPLState *get_ipl_device(void)
@@ -286,6 +387,8 @@ static void s390_ipl_realize(DeviceState *dev, Error **errp)
      * TODO: there should be a better way to do this.
      */
     qemu_register_reset(resettable_cold_reset_fn, dev);
+
+    s390_ipl_create_cert_store(&ipl->cert_store);
 }
 
 static const Property s390_ipl_properties[] = {
@@ -914,8 +1017,6 @@ void s390_ipl_prepare_cpu(S390CPU *cpu)
     cpu->env.psw.addr = ipl->start_addr;
     cpu->env.psw.mask = IPL_PSW_MASK;
 
-    s390_ipl_create_cert_store(&ipl->cert_store);
-
     if (!ipl->kernel || ipl->iplb_valid) {
         cpu->env.psw.addr = ipl->bios_start_addr;
         if (!ipl->iplb_valid) {
-- 
2.56.1


