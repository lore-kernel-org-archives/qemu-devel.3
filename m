Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3002B606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 00:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=L3+/4sPA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYBnk-0004Oo-Kk; Mon, 30 Nov 2026 19:32:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xYBnR-0004OJ-FF
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 19:32:39 -0500
Received: from pv-2003f-snip6-3.eps.apple.com ([2a01:b747:3003:205::3f]
 helo=outbound.pv.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xYBnP-00077N-Cj
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 19:32:37 -0500
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-1a-60-percent-2 (Postfix) with ESMTPS id
 46C1C1800BA6; Tue, 01 Dec 2026 00:32:29 +0000 (UTC)
X-ICL-RepId: 01a22f04-70e2-7e1d-808e-86f809f8162f
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1796085153; x=1827621153;
 bh=ZUyeN29/o+x6cqxK2JGP7iZJv1+ilEnEVfZAsS878KM=;
 h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme;
 b=L3+/4sPAaFICrzmck2lppDeNwoPlYeWdOcXqkDsgF8CPiod9JNMyWMeJ+9iXG81KN5Z8C9SNDClP7yorm0Ub3bL09rBFY/0bwxPQcvbMm8mgqonN6MzK4CNFZtH5AwA8SSujedkGRnSpYf4oP2ZcrgMCLeny/3YyhXdLHRmWbtadeqI0U+9BiG01wsOcibirIbE2aUtHWYsUrhLiuvy7SxT3CCk6Y9hQbNbRQn5W4j30D6fj8uKCeo1pNSwBRbsMZMwjdU2tCbKVz+lI9uAsuhg9G4iBxoAUr/ntP+p6HZalalQCr+0scFf2UHzXpQhxDg9/hzRCcwyrOSk1HcnNCA==
mail-alias-created-date: 1752046281608
Received: from localhost.localdomain (unknown [17.156.192.29])
 by p00-icloudmta-asmtp-us-west-1a-60-percent-2 (Postfix) with ESMTPSA id
 EF8C71800C67; Tue, 01 Dec 2026 00:32:27 +0000 (UTC)
From: Mohamed Mediouni <mohamed@unpredictable.fr>
To: qemu-devel@nongnu.org
Cc: Pedro Barbuda <pbarbuda@microsoft.com>,
 Mohamed Mediouni <mohamed@unpredictable.fr>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH] whpx: i386: do not override CET/IBT CPUID values
Date: Tue,  1 Dec 2026 01:32:24 +0100
Message-ID: <20261201003224.89150-1-mohamed@unpredictable.fr>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 112qjiKMXC_xYwdBa8iybAJSPHAiegAv
X-Proofpoint-GUID: 112qjiKMXC_xYwdBa8iybAJSPHAiegAv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwMSBTYWx0ZWRfX+XkiAucBZG2B
 T6ssFoPlc1W+BLW2gZCnfNEqUQKMTO/GcYqUHckPYPnVMOTAukEe+G3b6ImC5WgcWl9tCVxX1Cy
 EwDJueMZOFnu/+fy8qCMoym5hdecnew=
X-Authority-Info-Out: v=2.4 cv=dcAVTnXe c=1 sm=1 tr=0 ts=6b0e159f
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=FseGFa0Ubrda8wqeEFuV:22 a=0NB-3GSlFr1h2OzbEROb:22 a=p0WdMEafAAAA:8
 a=KKAkSRfTAAAA:8 a=eitF39eMMvuAzB9NZyUA:9 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwMSBTYWx0ZWRfXz53WzyzgLV5F
 gXxpdncv6ktsCdwNHBjV+F91v4sFKncNqaHjN6Dmo44UCiJRY/ufZxB7w9jjGAqneOZJMI/TI+H
 iGEPnszj8P8ctzZBFD5DOlSrvLWw4gly3iOEDsUWzQphaXM9zEOf7orp+7FlPISo9YdG9KRdloC
 yfSQ4LjRFvNZhLpct5XShMtj2EHkbdxXWK0ISOp8vYZ8DRWI3G4KFOVVzB4SOfoc1HS6N5tuMIv
 JLd6VdRfnnbcgye9BMIZfpwu69D1e5930LQjuRm4HvSRQRc4i5X5WYUtPFuWPy/ZoFwzcGeHx02
 r4ZqFzUQaqAn5jvblBnElo5DZ/nZFiUKyMZq4lWUW9uITsg+JKYdmcuWn0Uh+k=
X-JNJ: AAAAAAAByVyDJMPjMoUwMljvkBrZZyJOVbfgq5V0IYdUyeR4pLVFQGBpzL6r+4vLLeic5Q
 Xu9qJGiCs/Qw7i9JdxcGUM9UgO2ATNoD0OTJ+BcsExfG3S26VGw1Z4SqxZhpAFLHABgCFg
 UmIwX1VH6uKToMeXSG6ygja0p0HYpol0npnY3JpOus6mutSsMvBXZZlwyGBRRazkNBGQci
 PUutmn44oKqeWOUvyyhzz6tneF17xDoMtxFxYuuguFu5x7gDGnTdzCvKLbXZsHKdLLo2+A
 eUkXc1ezBQS/6f4fvbgrZcHRq41izXIL5UE2ifK0qS5Qc3wDqhYPh/C1i5k6T0kiqRlmcQ
 IeGFO8NhBBNtDeASQxFiww8CEODgqV9r9qYg2odVI4JEhpL03uuMATB0cH/X8atJK6Ifjw
 CKg1cvJphZKezB1BwQ+hwRSiBcwTOB6Aglgu3uggSovtit+jpo+6sT8CRL4lKOF8WezqBd
 Kjbu+F7zbz2/hlgLZzAnE/HkU7kb6Cmmk8TnvpXj2hSPpwJK60kamEbmLbxBYh6iVeRhvk
 fLsHr1TIaqX7EICIqxgjsDRTRY725JE5uwpXaFOxuzVpzFNEK3cKmbJ8P4V3Ui4ietdOp0
 5mpJFQVQitd9oFrVJ3C2j4h9PGpc/ZDbp1IJWKckQ+Cz481G4ng99w1nkfA6VM+KEAGJcY
 N+QnZVkVixPvT/VdMkB6h5AA/slZ8itDIMeK1quwTg6PrTUIS9axHxltg64U1tTF9Uh2Vq
 /66jzzDBErig70YJjyTpFbYVvM784z+pHFXQ/iS4783jWwZRtaXA678IfIpcfjcnTD0ODj
 KsKDuqDEtS7q5Bexq9UWsrCR5TwBxFfFCdMIF2zpkAe9qORGGLXseSAO3gH0lMTt+epOig
 yW17Q6Ty61ohUffSAx+/NxD2Ma7aBobRVitaD6YBUcilbb5AiLItNUyLDFvyaJzvJ2Wm4y
 4yqoRjukEsO1eXcTkGefxR2yVm9cFBRgtXF2d1jFYVrRWbY06VTpG0lM7iKEHB8rBguEzW
 jNfbuV6UosG8p/kUYctnnpd496pBoUtOoVJ9SgTh6e1j0yAcmt5/N9nqDbz07+tJc0RyLI
 JPDkLll/wLgYforDHaGRBAkDaBPVShkKg7xpacbXtCzIUSBjfM520U30Al7KpFuMJ6N73Y
 /wHgFRHWmGegouWE530mpYeArbA5F4ojRjWiEQqNs7e7mSLpsxqgcpUJhFlWvlU/l4I9b6
 BON6wXI+S2klKsjo5QUkQDUNVQ0=
Received-SPF: pass client-ip=2a01:b747:3003:205::3f;
 envelope-from=mohamed@unpredictable.fr; helo=outbound.pv.icloud.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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

From: Mohamed Mediouni <mohamed.mediouni@linaro.org>

There's no need to anymore, and there's a user
ask to be able to disable it as it causes instability
on some systems.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5031
Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/i386/whpx/whpx-all.c | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/target/i386/whpx/whpx-all.c b/target/i386/whpx/whpx-all.c
index df1c772eb3..80d7743505 100644
--- a/target/i386/whpx/whpx-all.c
+++ b/target/i386/whpx/whpx-all.c
@@ -2685,19 +2685,6 @@ int whpx_vcpu_run(CPUState *cpu)
             /* Dynamic depending on XCR0 and XSS, so query DefaultResult */
             if (vcpu->exit_ctx.CpuidAccess.Rax == 0x07
                 && vcpu->exit_ctx.CpuidAccess.Rcx == 0) {
-                if (vcpu->exit_ctx.CpuidAccess.DefaultResultRdx
-                    & CPUID_7_0_EDX_CET_IBT) {
-                    reg_values[3].Reg32 |= CPUID_7_0_EDX_CET_IBT;
-                } else {
-                    reg_values[3].Reg32 &= ~CPUID_7_0_EDX_CET_IBT;
-                }
-
-                if (vcpu->exit_ctx.CpuidAccess.DefaultResultRcx
-                    & CPUID_7_0_ECX_CET_SHSTK) {
-                    reg_values[2].Reg32 |= CPUID_7_0_ECX_CET_SHSTK;
-                } else {
-                    reg_values[2].Reg32 &= ~CPUID_7_0_ECX_CET_SHSTK;
-                }
 
                 if (vcpu->exit_ctx.CpuidAccess.DefaultResultRcx
                     & CPUID_7_0_ECX_OSPKE) {
-- 
2.54.0 (Apple Git-157)


