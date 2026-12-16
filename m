Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F454606A321
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:06:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QDH9yijE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdx7q-0003aH-T2; Wed, 16 Dec 2026 17:05:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdx7o-0003Zm-TQ; Wed, 16 Dec 2026 17:05:28 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xdx7m-0008UX-RZ; Wed, 16 Dec 2026 17:05:28 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGKUgxw484699; Wed, 16 Dec 2026 22:05:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=hpuX1wcORKemOQXhj
 V6vbyyO8nAFeoPL4GkGef1chGk=; b=QDH9yijEwqpLhwgpCIhmZ+IFyaSwX81U4
 FNTk8+1bFYG5EGMJbdZYQz4XDcQn7XO2iJECVvaXNZvUHpgBFmK3ulCEZzKF+kuM
 J7FqEm9kFWmCSsye3grRfJEjnf7pW0Y0KttulmSRS7mp1MHgsbuP2tnampmYH10T
 klFCln/Qyr1AL50LAI51et4+UZgPx8D07ML7oNXwCHSu3rsCSrjB8N2NAhe14/M1
 UqrqmClTWMhRCOMVpjGeeGZqghV4mCv8QxE3dNEQm+5BBjtYtLBI92lQYgYad4sh
 PT2mPGdEB0H/kbyK+4g/IL2YLOOUsqvurnB24dIObtR/ttTJ5+09g==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfwg23w-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:05:20 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK8OuB3864131; Wed, 16 Dec 2026 22:05:19 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jknvfb1xk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:05:19 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BGM5H3129229744
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Dec 2026 22:05:17 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9D97C58061;
 Wed, 16 Dec 2026 22:05:17 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 19ADF58056;
 Wed, 16 Dec 2026 22:05:06 +0000 (GMT)
Received: from li-bd0dea4c-2912-11b2-a85c-e84940f94d2e.damusercontent.com
 (unknown [9.43.117.201])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 16 Dec 2026 22:05:05 +0000 (GMT)
From: Utkarsh Verma <uverma@linux.ibm.com>
To: qemu-devel@nongnu.org, qemu-ppc@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: Chinmay Rath <rathc@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, BALATON Zoltan <balaton@eik.bme.hu>,
 Glenn Miles <milesg@linux.ibm.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Bernhard Beschow <shentey@gmail.com>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>,
 Aditya Gupta <adityag@linux.ibm.com>, Utkarsh Verma <uverma@linux.ibm.com>
Subject: [RFC PATCH 05/20] hw/ppc/pef: move KVM SVM code into kvm.c/kvm-stub.c
Date: Thu, 17 Dec 2026 03:30:51 +0530
Message-ID: <20261216220106.1475167-6-uverma@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216220106.1475167-1-uverma@linux.ibm.com>
References: <20261216220106.1475167-1-uverma@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b230b20 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=MQtZPh8pnJpRIPo020UA:9
X-Proofpoint-ORIG-GUID: 2YPhf5fUVvo-v4NdNXGpwhB4pVPJT2sl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfXxJqwiEE+AJGe
 PDyqjkHOI4gvGwYX5+Bfo50p0Y0gI2Io59JWq5IRj2UmYZ2C2FzQY9BEPXJ4Qz4NABMsUhrtuYO
 WdP8jywXmCYfOXDXDRWm/eopClsFHUE=
X-Proofpoint-GUID: qWJ1J0shAmba0F4MoLElxg7gFf6QbFIR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX8u5GJsIzJmzO
 Du3p9WrEff8vlHmLBxdfbzfStCr2D72L4T+gwVAoq71hYRmbPro1wW9iAvAgQjN5BXjLPJO7Nls
 PZlB3EK3Hj5Y7UjZHkgbnNCHO7MY/PdBQTDRDn4iZJgC74kCK8+/I50A+YLbchIkFQ9dZSh9uOe
 sLwTZgxo4DcrARQLJuEC7RBKSw2vf814i+NpJg8hcSLGIBhlpPNB+y7w49aeNJzXFpXqMAPFzkz
 nS9bKJy+nNklxtEkk03NYDkYjSofJ6Goy7SEmSXhUS0AlHlRu5vCIFFJEn+GQo5sy2cVkG4I6R6
 81JabORpxxKQXrWW/iPlDVWKsHjTzABWHwn1OzULIUN/xG60gP5ffNJC6Hv1Y2J1W2rsDi+xUZd
 5cXzkLhTBPBwatMkVRy75IoprgVv1GpGWSr4gn8YKIQviiC54UH2HGEX0etJBX2RNah2/virjLu
 uh4epmpit4nB3nduJeQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160087
Received-SPF: pass client-ip=148.163.156.1; envelope-from=uverma@linux.ibm.com;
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kvmppc_svm_init() and kvmppc_svm_off() use KVM ioctl and capability
calls under CONFIG_KVM.
To remove the CONFIG_KVM ifdefs, move their implementation to
target/ppc/kvm.c, declare prototypes in kvm_ppc.h, and add stubs in
kvm-stub.c for non KVM version (built when CONFIG_KVM is unset).

AI-used-for: code
Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
---
 hw/ppc/pef.c          | 54 +------------------------------------------
 target/ppc/kvm-stub.c | 10 ++++++++
 target/ppc/kvm.c      | 46 ++++++++++++++++++++++++++++++++++++
 target/ppc/kvm_ppc.h  |  3 +++
 4 files changed, 60 insertions(+), 53 deletions(-)

diff --git a/hw/ppc/pef.c b/hw/ppc/pef.c
index 39b4ce94f1..52af2d58d8 100644
--- a/hw/ppc/pef.c
+++ b/hw/ppc/pef.c
@@ -13,7 +13,7 @@
 #include "qapi/error.h"
 #include "qom/object_interfaces.h"
 #include "system/kvm.h"
-#include "migration/blocker.h"
+#include "kvm_ppc.h"
 #include "system/confidential-guest-support.h"
 
 #define TYPE_PEF_GUEST "pef-guest"
@@ -39,58 +39,6 @@ struct PefGuest {
     ConfidentialGuestSupport parent_obj;
 };
 
-static int kvmppc_svm_init(ConfidentialGuestSupport *cgs, Error **errp)
-{
-#ifdef CONFIG_KVM
-    static Error *pef_mig_blocker;
-
-    if (!kvm_check_extension(kvm_state, KVM_CAP_PPC_SECURE_GUEST)) {
-        error_setg(errp,
-                   "KVM implementation does not support Secure VMs (is an ultravisor running?)");
-        return -1;
-    } else {
-        int ret = kvm_vm_enable_cap(kvm_state, KVM_CAP_PPC_SECURE_GUEST, 0, 1);
-
-        if (ret < 0) {
-            error_setg(errp,
-                       "Error enabling PEF with KVM");
-            return -1;
-        }
-    }
-
-    /* add migration blocker */
-    error_setg(&pef_mig_blocker, "PEF: Migration is not implemented");
-    /* NB: This can fail if --only-migratable is used */
-    migrate_add_blocker(&pef_mig_blocker, &error_fatal);
-
-    cgs->ready = true;
-
-    return 0;
-#else
-    g_assert_not_reached();
-#endif
-}
-
-/*
- * Don't set error if KVM_PPC_SVM_OFF ioctl is invoked on kernels
- * that don't support this ioctl.
- */
-static int kvmppc_svm_off(Error **errp)
-{
-#ifdef CONFIG_KVM
-    int rc;
-
-    rc = kvm_vm_ioctl(KVM_STATE(current_accel()), KVM_PPC_SVM_OFF);
-    if (rc && rc != -ENOTTY) {
-        error_setg_errno(errp, -rc, "KVM_PPC_SVM_OFF ioctl failed");
-        return rc;
-    }
-    return 0;
-#else
-    g_assert_not_reached();
-#endif
-}
-
 static int pef_kvm_init(ConfidentialGuestSupport *cgs, Error **errp)
 {
     if (!object_dynamic_cast(OBJECT(cgs), TYPE_PEF_GUEST)) {
diff --git a/target/ppc/kvm-stub.c b/target/ppc/kvm-stub.c
index ba55837838..1dd2549e54 100644
--- a/target/ppc/kvm-stub.c
+++ b/target/ppc/kvm-stub.c
@@ -358,3 +358,13 @@ int kvm_handle_nmi(PowerPCCPU *cpu, struct kvm_run *run)
 {
     g_assert_not_reached();
 }
+
+int kvmppc_svm_init(ConfidentialGuestSupport *cgs, Error **errp)
+{
+    g_assert_not_reached();
+}
+
+int kvmppc_svm_off(Error **errp)
+{
+    g_assert_not_reached();
+}
diff --git a/target/ppc/kvm.c b/target/ppc/kvm.c
index b1886fc76b..23f8e22a9f 100644
--- a/target/ppc/kvm.c
+++ b/target/ppc/kvm.c
@@ -48,6 +48,8 @@
 #include "qemu/mmap-alloc.h"
 #include "elf.h"
 #include "system/kvm_int.h"
+#include "migration/blocker.h"
+#include "system/confidential-guest-support.h"
 #include "system/kvm.h"
 #include "accel/accel-cpu-target.h"
 
@@ -3126,3 +3128,47 @@ void kvmppc_icbi_range(PowerPCCPU *cpu, uint8_t *addr, int len)
         asm volatile("icbi 0,%0" : : "r"(p));
     }
 }
+
+int kvmppc_svm_init(ConfidentialGuestSupport *cgs, Error **errp)
+{
+    static Error *pef_mig_blocker;
+
+    if (!kvm_check_extension(kvm_state, KVM_CAP_PPC_SECURE_GUEST)) {
+        error_setg(errp,
+                   "KVM implementation does not support Secure VMs (is an ultravisor running?)");
+        return -1;
+    } else {
+        int ret = kvm_vm_enable_cap(kvm_state, KVM_CAP_PPC_SECURE_GUEST, 0, 1);
+
+        if (ret < 0) {
+            error_setg(errp,
+                       "Error enabling PEF with KVM");
+            return -1;
+        }
+    }
+
+    /* add migration blocker */
+    error_setg(&pef_mig_blocker, "PEF: Migration is not implemented");
+    /* NB: This can fail if --only-migratable is used */
+    migrate_add_blocker(&pef_mig_blocker, &error_fatal);
+
+    cgs->ready = true;
+
+    return 0;
+}
+
+/*
+ * Don't set error if KVM_PPC_SVM_OFF ioctl is invoked on kernels
+ * that don't support this ioctl.
+ */
+int kvmppc_svm_off(Error **errp)
+{
+    int rc;
+
+    rc = kvm_vm_ioctl(KVM_STATE(current_accel()), KVM_PPC_SVM_OFF);
+    if (rc && rc != -ENOTTY) {
+        error_setg_errno(errp, -rc, "KVM_PPC_SVM_OFF ioctl failed");
+        return rc;
+    }
+    return 0;
+}
diff --git a/target/ppc/kvm_ppc.h b/target/ppc/kvm_ppc.h
index 8ab820060d..5e2dbd0077 100644
--- a/target/ppc/kvm_ppc.h
+++ b/target/ppc/kvm_ppc.h
@@ -93,6 +93,9 @@ void kvmppc_set_reg_tb_offset(PowerPCCPU *cpu, int64_t tb_offset);
 
 int kvm_handle_nmi(PowerPCCPU *cpu, struct kvm_run *run);
 
+int kvmppc_svm_init(ConfidentialGuestSupport *cgs, Error **errp);
+int kvmppc_svm_off(Error **errp);
+
 void kvmppc_do_eieio(void);
 
 #define kvmppc_eieio() \
-- 
2.55.0


