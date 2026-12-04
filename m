Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75251606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 00:31:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=Wkc1TtVd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZHBv-0003i4-JP; Thu, 03 Dec 2026 19:30:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dennis@reusswig.codes>)
 id 1xZGpN-00006P-IB
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 19:07:08 -0500
Received: from mail-05.mail-europe.com ([85.9.206.169])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dennis@reusswig.codes>)
 id 1xZGpK-0005On-L4
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 19:07:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
 s=protonmail3; t=1796342809; x=1796602009;
 bh=nvtxFvxGLUYldheWbK1oY7P3P908+HEPQG5nyQ0i4VI=;
 h=From:Date:Subject:Message-Id:To:Cc:From:To:Cc:Date:Subject:
 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=Wkc1TtVddUGcsfZhwYpSEjjzmGkEO0d7Fs0USF4woqnE9oj5yWxihCNvrOTq4Gg+a
 sPw23RIyyaxDzR8SofXu96ns/gsdpJXKOOUOy8Nik2k4cd/4UA8EfTf8WMmwbcrQyd
 i/AsLIAPvNTJtZ93nK1W2repcsdsid9ZYD/61PJLmnuEAO6bBvFGOu+O8mzopk4iyg
 V2BDbI5MrhAurS1OqUGp3yPU50QWaWf3XG+R7ueEus/JcWsjfrBiFZ0bIdbcyWQj/R
 x0fR+xh1NerwcB1N+QezNVoZIfQtnZGvsrXVKwwUg9NURe6Nom1zpbzas6I3cUhsPa
 8B8JLomr5xcDg==
X-Pm-Submission-Id: 4jgWxw73rwz2ScNB
From: =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
Date: Fri, 04 Dec 2026 01:06:37 +0100
Subject: [PATCH] target/i386: Add vmx-ept-sss feature for supervisor
 shadow-stack control
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-vmx-ept-sss-v1-1-5059141bd197@reusswig.codes>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwMT3bLcCt3UghLd4uJiXZNUQ4s0S0sjMwtjMyWgjoKi1LTMCrBp0bG
 1tQBIl8LZXQAAAA==
X-Change-ID: 20261204-vmx-ept-sss-4e18f9926836
To: qemu-devel@nongnu.org
Cc: kvm@vger.kernel.org, Paolo Bonzini <pbonzini@redhat.com>, 
 Zhao Liu <zhao1.liu@intel.com>, 
 =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3672; i=dennis@reusswig.codes; 
 h=from:subject:message-id;
 bh=ho/hyPkfiDwT2cf5CilY3oxz+cSGRfM9Uoql5fkUHjg=; 
 b=owEBbQKS/ZANAwAIAWBucoRlTGuCAcsmYgBrEgQUCsIWtxzq2Qao5ZjetNqMGUew29ZbwWQRs
 OgoWYl389yJAjMEAAEIAB0WIQS59eJ1vy/tsv/LkIBgbnKEZUxrggUCaxIEFAAKCRBgbnKEZUxr
 gjbtD/9/vvPd9x2L2daJ4Xw6bj4gczU4hb3i9CzZqZIa5J2bX5swXGGPq31PX7z4N/TjancxJ1b
 bij7r8i3gX4VjYye09LakMDsOAIIflDGJ/jTZFOli6E+pOb5OgZgqaaWhebSYvoX+c2oFdSFFOT
 LUSchGgkF2qsk2+bPM3Cd3xrPc75ZweC9mLPhvhAzjp/7qL+yFvvQxMGIjwAtKt6ajTPiwiFQ/M
 jKYHZUkYr0XB/0ZbGKKgVK1teErC8kSTOpeZSeT+IVcafO/W8igTTVYG7r19KDbcW9QEZVRMzdN
 VwqBNcRSfGznLL374OWEcXg/jS6BxW7k5KvpNSIOLjyndmwpOFdbMeF0wPWs/uQY6V5yXltDBFv
 hYKn/vfl85WJRmqT1dRsO5vHTQjXOWWlV7ROc4I8anTxmvJPdhe0400iQcuFDecuHIDkLOklciL
 gP/F+nRdenHrYHO0MfCtzbX3ClrtrZOS7iGDDF2u3nMNBKV3JgKxg2JkxeRRm3rbxt8ayBiRis3
 efHAUneG3tYQ6r8DQ8ilOFZRGS+cNvUy1HLfE/O3++mXAMYLITj1A5nVzbkfpYn2btktALp4okN
 1ikVjKVO0wcKTcntzTlK3Y8UjmLtLNc0OQIHLwlZIsWZPlco8l77Z8OnD3G14JNwvxvkKo3sjkP
 vJdBCDrXHAgov1w==
X-Developer-Key: i=dennis@reusswig.codes; a=openpgp;
 fpr=D8E955E3BCD7A0A0DEDE55D1B92D668A3A02E8CA
Received-SPF: pass client-ip=85.9.206.169; envelope-from=dennis@reusswig.codes;
 helo=mail-05.mail-europe.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 03 Dec 2026 19:30:20 -0500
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

IA32_VMX_EPT_VPID_CAP bit 23 reports supervisor shadow-stack control
for EPT (EPTP bit 7, EPT entry bit 60).  QEMU does not name the bit, so
it is dropped from the VMX capabilities of the guest even when KVM
supports it for nested guests.  Name it "vmx-ept-sss" so that
"-cpu host" passes it through, and drop it when the guest has no
shadow stacks (cet-ss=off).

Windows with Hyper-V/VBS appears to enable CET for its guests only
when it is offered MBEC, and with CET it does not boot unless this bit
is set.  KVM support for supervisor shadow-stack control in nested EPT
is posted at
https://lore.kernel.org/r/20261204-nested-sss-v1-0-57de06f58b2b@reusswig.codes

Signed-off-by: Dennis Reußwig <dennis@reusswig.codes>
---
This depends on the KVM series linked above, which makes KVM offer the
capability to L1; without it the new property stays off.  It is meant
for the next development cycle, and I am happy to resend once the KVM
part is merged.

Named CPU models are not changed.  The current versions of
SapphireRapids, GraniteRapids, SierraForest, ClearwaterForest and
DiamondRapids combine vmx-mbec with cet-ss, so they would need new
versions with vmx-ept-sss; I can send that as a follow-up once the KVM
part is merged.

Tested on an Intel Core i7-13700K with the KVM series, on top of QEMU
v11.2.0-rc3.  "-cpu host" reports vmx-ept-sss=on, "-cpu
host,cet-ss=off" reports it off, and Windows 11 with VBS and HVCI boots
with MBEC exposed to L1.  With QEMU 11.1.4, which drops the bit, the
same guest fails to boot on the patched kernel.
---
 target/i386/cpu.c | 6 +++++-
 target/i386/cpu.h | 1 +
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/target/i386/cpu.c b/target/i386/cpu.c
index 40974bee26..ecec5c72d0 100644
--- a/target/i386/cpu.c
+++ b/target/i386/cpu.c
@@ -1753,7 +1753,7 @@ FeatureWordInfo feature_word_info[FEATURE_WORDS] = {
             NULL, NULL, NULL, NULL,
             NULL, NULL, NULL, NULL,
             "vmx-ept-2mb", "vmx-ept-1gb", NULL, NULL,
-            "vmx-invept", "vmx-eptad", "vmx-ept-advanced-exitinfo", NULL,
+            "vmx-invept", "vmx-eptad", "vmx-ept-advanced-exitinfo", "vmx-ept-sss",
             NULL, "vmx-invept-single-context", "vmx-invept-all-context", NULL,
             NULL, NULL, NULL, NULL,
             "vmx-invvpid", NULL, NULL, NULL,
@@ -2051,6 +2051,10 @@ static FeatureDep feature_dependencies[] = {
         .from = { FEAT_7_1_EAX,             CPUID_7_1_EAX_FRED },
         .to = { FEAT_VMX_ENTRY_CTLS,        VMX_VM_ENTRY_LOAD_IA32_FRED },
     },
+    {
+        .from = { FEAT_7_0_ECX,             CPUID_7_0_ECX_CET_SHSTK },
+        .to = { FEAT_VMX_EPT_VPID_CAPS,     MSR_VMX_EPT_SSS },
+    },
 };
 
 typedef struct X86RegisterInfo32 {
diff --git a/target/i386/cpu.h b/target/i386/cpu.h
index 3945e90371..03d8971691 100644
--- a/target/i386/cpu.h
+++ b/target/i386/cpu.h
@@ -1374,6 +1374,7 @@ uint64_t x86_cpu_get_supported_feature_word(X86CPU *cpu, FeatureWord w);
 #define MSR_VMX_EPT_INVEPT                           (1ULL << 20)
 #define MSR_VMX_EPT_AD_BITS                          (1ULL << 21)
 #define MSR_VMX_EPT_ADVANCED_VMEXIT_INFO             (1ULL << 22)
+#define MSR_VMX_EPT_SSS                              (1ULL << 23)
 #define MSR_VMX_EPT_INVEPT_SINGLE_CONTEXT            (1ULL << 25)
 #define MSR_VMX_EPT_INVEPT_ALL_CONTEXT               (1ULL << 26)
 #define MSR_VMX_EPT_INVVPID                          (1ULL << 32)

---
base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
change-id: 20261204-vmx-ept-sss-4e18f9926836

Best regards,
-- 
Dennis Reußwig <dennis@reusswig.codes>


