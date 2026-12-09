Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A628A606A682
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Ou6H1auv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbJDv-000766-HC; Wed, 09 Dec 2026 10:04:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andy0x48@linux.ibm.com>)
 id 1xbJDt-00074y-6K; Wed, 09 Dec 2026 10:04:49 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andy0x48@linux.ibm.com>)
 id 1xbJDr-0004X5-8S; Wed, 09 Dec 2026 10:04:48 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9AUZ9s3645801; Wed, 9 Dec 2026 15:04:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=2+qeaogV/P/L7+h+g
 SIQWLBrPvWPj+uVDM7VVYhDPco=; b=Ou6H1auvuFVoIDi1JiwBRDWQod5cLcfyI
 3DvcgT+jt7nSy7HB7RSKcQVCmtz+WiokJiomZWrKGGNhLrKZ3a1UP2F4s/ZdaYZI
 uGCGl5IfkAHIijaSebV25QEllGGqbEMZJxN8pzfhOqySXkV6bCU9bnaSJ/+uzubk
 W4uXPUPt/ef882sQphvQQKCYaqAJAXJnqwwP3YbsO7g/qNfPDNiSunTbTpIQ+1dY
 Qt1qUA2wl2wzzfONZ54HBW1xXIymbhGizyd+uOLNiQBjktKgSozwSAow8XY+HFAR
 v5zlviX9u1J5QD3pf9avJAdwdqiV9BJXrSHIXup4QmqReOZm1VxfA==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43caq3-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 09 Dec 2026 15:04:43 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9AYbIP2820395; Wed, 9 Dec 2026 15:04:42 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee285scn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 09 Dec 2026 15:04:42 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B9F4fjI22676028
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 9 Dec 2026 15:04:41 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7EC025805F;
 Wed,  9 Dec 2026 15:04:41 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 29CA85806A;
 Wed,  9 Dec 2026 15:04:39 +0000 (GMT)
Received: from work.ibm.com (unknown [9.111.52.10])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Wed,  9 Dec 2026 15:04:38 +0000 (GMT)
From: Andrew Holden <andy0x48@linux.ibm.com>
To: qemu-devel@nongnu.org, iii@linux.ibm.com, freude@linux.ibm.com
Cc: qemu-s390x@nongnu.org, richard.henderson@linaro.org, david@kernel.org,
 cohuck@redhat.com, farman@linux.ibm.com, mjrosato@linux.ibm.com,
 Andrew Holden <andy0x48@linux.ibm.com>
Subject: [PATCH v3 1/3] target/s390x: export access_prepare, access_memmove,
 and add memcpy helpers
Date: Wed,  9 Dec 2026 15:04:32 +0000
Message-ID: <20261209150434.1630603-2-andy0x48@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209150434.1630603-1-andy0x48@linux.ibm.com>
References: <20261209150434.1630603-1-andy0x48@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX6qHEWgKt/t3w
 zRiJb/CQ32bNMez5kVVTr9x3D5NioFVOEe0oX7V6foVudPSyVPdWu5OSbL/ABlJovzU0c0JdLb/
 HJk9+LB3M2ddbkuRbhP/sM9/5Z00/L6HhNQ93Zhe1n3hhLMSXyCYgi162Qje2fcdFpX24VA5t/l
 WQFufo3MQ64NNKjq/5MezFrubaAeexD2J9T5MucbhJT9sG/Qm59GvZgBvEa2OJIjmrsd8nzl7g0
 ge/GMMKIjCckLqc1VEMEpckqIlJDtTvTis+Cb/uYAjU1bO83CbCxz0G6kz04AoYWLHSz8TuLiFF
 nvfMv1Q8sjIP//tmgovp2VbRp/QyydZ+PzmDQykIpAc2m9SePMMI3gMnHtMB3+nra2p4HrwjvY1
 GdchL0QT6ODMTIh/C7Wyot5IkrixC2HFAmwXps5dqRsZzSB3cs6FnGcELz+aZ3NKeVBIVXsi6KW
 PZtJWJLkATGfApMNjOw==
X-Proofpoint-GUID: LAvf_CovJ1UZ6T2c-YP9HKLxfAEYDgBZ
X-Proofpoint-ORIG-GUID: LAvf_CovJ1UZ6T2c-YP9HKLxfAEYDgBZ
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b196e0b cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=ifCiYia73XoWSAWbBXsA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfXxAhQlJjgX6i1
 P4dtRSHQ9/4VvJp9fKywhDAVZkiTCq/c1Vp74BI+E6YfKHciujSU/xMFTrPbF5dYw60cudPDFTM
 gRQuVHFOohtb2Eu73WYrl71Z5NS7m7s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090056
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=andy0x48@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The helpers are needed by CPACF AES for a partial completion fix. There
is no functional change with this modification.

Also introduce access_memcpy_to_buf() and access_memcpy_from_buf() to
mem_helper.c. These new functions copy a chunk of memory between guest
description and a plain host-side buffer. These utilise direct memcpy()
on the probed host pointer/s, falling back to safe byte-by-byte helpers
only for non-faulting pages.

Signed-off-by: Andrew Holden <andy0x48@linux.ibm.com>
---
 target/s390x/s390x-internal.h | 31 ++++++++++++
 target/s390x/tcg/mem_helper.c | 89 ++++++++++++++++++++++++-----------
 2 files changed, 93 insertions(+), 27 deletions(-)

diff --git a/target/s390x/s390x-internal.h b/target/s390x/s390x-internal.h
index 1dfd4317d2..81a9c993f2 100644
--- a/target/s390x/s390x-internal.h
+++ b/target/s390x/s390x-internal.h
@@ -372,6 +372,37 @@ void ioinst_handle_sal(S390CPU *cpu, uint64_t reg1, uintptr_t ra);
 
 
 /* mem_helper.c */
+
+/* An access covers at most 4096 bytes and therefore at most two pages. */
+typedef struct S390Access {
+    vaddr vaddr1;
+    vaddr vaddr2;
+    void *haddr1;
+    void *haddr2;
+    uint16_t size1;
+    uint16_t size2;
+    /*
+     * If we can't access the host page directly, we'll have to do I/O access
+     * via ld/st helpers. These are internal details, so we store the
+     * mmu idx to do the access here instead of passing it around in the
+     * helpers.
+     */
+    int mmu_idx;
+} S390Access;
+
+void access_prepare(S390Access *ret, CPUS390XState *env, vaddr vaddr,
+                    int size, MMUAccessType access_type, int mmu_idx,
+                    uintptr_t ra);
+uint8_t access_get_byte(CPUS390XState *env, S390Access *access, int offset,
+                        uintptr_t ra);
+void access_set_byte(CPUS390XState *env, S390Access *access, int offset,
+                     uint8_t byte, uintptr_t ra);
+void access_memmove(CPUS390XState *env, S390Access *desta,
+                    S390Access *srca, uintptr_t ra);
+void access_memcpy_to_buf(CPUS390XState *env, uint8_t *dest,
+                          S390Access *srca, uintptr_t ra);
+void access_memcpy_from_buf(CPUS390XState *env, S390Access *desta,
+                            const uint8_t *src, uintptr_t ra);
 void probe_write_access(CPUS390XState *env, uint64_t addr, uint64_t len,
                         uintptr_t ra);
 
diff --git a/target/s390x/tcg/mem_helper.c b/target/s390x/tcg/mem_helper.c
index baf074240f..c8b0dd9e51 100644
--- a/target/s390x/tcg/mem_helper.c
+++ b/target/s390x/tcg/mem_helper.c
@@ -126,23 +126,6 @@ static inline void cpu_stsize_data_ra(CPUS390XState *env, uint64_t addr,
     }
 }
 
-/* An access covers at most 4096 bytes and therefore at most two pages. */
-typedef struct S390Access {
-    vaddr vaddr1;
-    vaddr vaddr2;
-    void *haddr1;
-    void *haddr2;
-    uint16_t size1;
-    uint16_t size2;
-    /*
-     * If we can't access the host page directly, we'll have to do I/O access
-     * via ld/st helpers. These are internal details, so we store the
-     * mmu idx to do the access here instead of passing it around in the
-     * helpers.
-     */
-    int mmu_idx;
-} S390Access;
-
 /*
  * With nonfault=1, return the PGM_ exception that would have been injected
  * into the guest; return 0 if no exception was detected.
@@ -219,10 +202,10 @@ static int access_prepare_nf(S390Access *access, CPUS390XState *env,
     return 0;
 }
 
-static inline void access_prepare(S390Access *ret, CPUS390XState *env,
-                                  vaddr vaddr, int size,
-                                  MMUAccessType access_type, int mmu_idx,
-                                  uintptr_t ra)
+void access_prepare(S390Access *ret, CPUS390XState *env,
+                    vaddr vaddr, int size,
+                    MMUAccessType access_type, int mmu_idx,
+                    uintptr_t ra)
 {
     int exc = access_prepare_nf(ret, env, false, vaddr, size,
                                 access_type, mmu_idx, ra);
@@ -257,8 +240,8 @@ static void access_memset(CPUS390XState *env, S390Access *desta,
     clear_helper_retaddr();
 }
 
-static uint8_t access_get_byte(CPUS390XState *env, S390Access *access,
-                               int offset, uintptr_t ra)
+uint8_t access_get_byte(CPUS390XState *env, S390Access *access,
+                        int offset, uintptr_t ra)
 {
     vaddr vaddr = access->vaddr1;
     void *haddr = access->haddr1;
@@ -277,8 +260,8 @@ static uint8_t access_get_byte(CPUS390XState *env, S390Access *access,
     }
 }
 
-static void access_set_byte(CPUS390XState *env, S390Access *access,
-                            int offset, uint8_t byte, uintptr_t ra)
+void access_set_byte(CPUS390XState *env, S390Access *access,
+                     int offset, uint8_t byte, uintptr_t ra)
 {
     vaddr vaddr = access->vaddr1;
     void *haddr = access->haddr1;
@@ -301,8 +284,8 @@ static void access_set_byte(CPUS390XState *env, S390Access *access,
  * Move data with the same semantics as memmove() in case ranges don't overlap
  * or src > dest. Undefined behavior on destructive overlaps.
  */
-static void access_memmove(CPUS390XState *env, S390Access *desta,
-                           S390Access *srca, uintptr_t ra)
+void access_memmove(CPUS390XState *env, S390Access *desta,
+                    S390Access *srca, uintptr_t ra)
 {
     int len = desta->size1 + desta->size2;
 
@@ -342,6 +325,58 @@ static void access_memmove(CPUS390XState *env, S390Access *desta,
     }
 }
 
+/*
+ * Copy length bytes from a prepared guest access into a host buffer.
+ */
+void access_memcpy_to_buf(CPUS390XState *env, uint8_t *dest,
+                          S390Access *srca, uintptr_t ra)
+{
+    int len = srca->size1 + srca->size2;
+
+    /*
+     * Fallback to slow access, just in case we don't have access
+     * to all host pages.
+     */
+    if (user_or_likely(srca->haddr1 &&
+                       (!srca->size2 || srca->haddr2))) {
+        memcpy(dest, srca->haddr1, srca->size1);
+
+        if (unlikely(srca->size2)) {
+            memcpy(dest + srca->size1, srca->haddr2, srca->size2);
+        }
+    } else {
+        for (int i = 0; i < len; i++) {
+            dest[i] = access_get_byte(env, srca, i, ra);
+        }
+    }
+}
+
+/*
+ * Copy length bytes from a host buffer into a prepared guest access.
+ */
+void access_memcpy_from_buf(CPUS390XState *env, S390Access *desta,
+                            const uint8_t *src, uintptr_t ra)
+{
+    int len = desta->size1 + desta->size2;
+
+    /*
+     * Fallback to slow access, just in case we don't have access
+     * to all host pages.
+     */
+    if (user_or_likely(desta->haddr1 &&
+                       (!desta->size2 || desta->haddr2))) {
+        memcpy(desta->haddr1, src, desta->size1);
+
+        if (unlikely(desta->size2)) {
+            memcpy(desta->haddr2, src + desta->size1, desta->size2);
+        }
+    } else {
+        for (int i = 0; i < len; i++) {
+            access_set_byte(env, desta, i, src[i], ra);
+        }
+    }
+}
+
 static int mmu_idx_from_as(uint8_t as)
 {
     switch (as) {
-- 
2.56.1


