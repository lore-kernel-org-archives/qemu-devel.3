Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E902B606A32F
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 04:00:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZ+cTAth
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf83x-0000rN-3i; Sat, 19 Dec 2026 22:58:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xf83v-0000qu-Tf
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 22:58:19 -0500
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xf83t-0006FM-UR
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 22:58:19 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E7872439C0;
 Sun, 20 Dec 2026 03:58:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9CED1F000D9;
 Sun, 20 Dec 2026 03:58:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797739095;
 bh=9jNTyZtIG9CxmujjdiCFT2fcS657V0rQk6fFMQxLOaE=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=iZ+cTAthonkP8Fznxpsqb8vtXSPc6xf3+Wzxw/I5tQ0jIKSCDPUlcx692JIWGSNvn
 qU/3+WuAp0UQuimVIHxuS22uCPFOnJR7pwB42DKGwNLYXreDCMqrXXM6KsdKSZlfY2
 Mc0FLR5pRqh/MUfoY9o/wW9KSZuyfYmcVxfg+laqFARkjbunFL0KGv16Jdl+vPaf+o
 m1mVLYmLgtgkD//EXhin8Km6rLimZaKeGKPwfFe8bl5CcvmgVEDghb6nZ0dW+iuoG+
 d9q16OdGQgc7Jc/dSN4UJzIIowRZjMRaAjUE7u6wmTnTdcVc1Qth7F2d3E0g2evs2E
 5Aim34vknTWkA==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 Helge Deller <deller@gmx.de>
Subject: [PULL v2 03/18] linux-user/hppa: export the vdso's clock functions
Date: Sun, 20 Dec 2026 04:57:53 +0100
Message-ID: <20261220035808.3555-4-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220035808.3555-1-deller@kernel.org>
References: <20261220035808.3555-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2600:3c0a:e001:78e:0:1991:8:25;
 envelope-from=deller@kernel.org; helo=sea.source.kernel.org
X-Spam_score_int: -56
X-Spam_score: -5.7
X-Spam_bar: -----
X-Spam_report: (-5.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.272,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Matt Turner <mattst88@gmail.com>

Since Linux 6.11 the parisc vdso exports __vdso_gettimeofday,
__vdso_clock_gettime and __vdso_clock_gettime64 under LINUX_6.11,
each a plain syscall. Export the same.

glibc looks up __vdso_clock_gettime64 at startup. On hppa, taking a
function's address makes a function descriptor, and glibc maps a page
to hold them, so a guest now gets the same mappings as on a real
machine.

Signed-off-by: Matt Turner <mattst88@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
---
 linux-user/hppa/vdso.S  |  20 ++++++++++++++++++++
 linux-user/hppa/vdso.ld |  17 +++++++++--------
 linux-user/hppa/vdso.so | Bin 2224 -> 2592 bytes
 3 files changed, 29 insertions(+), 8 deletions(-)

diff --git a/linux-user/hppa/vdso.S b/linux-user/hppa/vdso.S
index a6f8da2981..cd7f9c5cdb 100644
--- a/linux-user/hppa/vdso.S
+++ b/linux-user/hppa/vdso.S
@@ -165,3 +165,23 @@ sigreturn_region_end:
 	.size	__kernel_sigtramp_rt, . - __kernel_sigtramp_rt
 	.type	__kernel_sigtramp_rt, @function
 	.globl	__kernel_sigtramp_rt
+
+/*
+ * arch/parisc/kernel/vdso32/vdso32_generic.c: the kernel's own
+ * implementations are plain syscalls too.
+ */
+.macro vdso_syscall name, nr
+\name:
+	.cfi_startproc
+	be,l	0x100(%sr2, %r0), %sr0, %r31
+	ldi	\nr, %r20
+	bv,n	%r0(%rp)
+	.cfi_endproc
+	.size	\name, . - \name
+	.type	\name, @function
+	.globl	\name
+.endm
+
+vdso_syscall __vdso_gettimeofday, __NR_gettimeofday
+vdso_syscall __vdso_clock_gettime, __NR_clock_gettime
+vdso_syscall __vdso_clock_gettime64, __NR_clock_gettime64
diff --git a/linux-user/hppa/vdso.ld b/linux-user/hppa/vdso.ld
index b17ad974f3..e203162ce2 100644
--- a/linux-user/hppa/vdso.ld
+++ b/linux-user/hppa/vdso.ld
@@ -17,17 +17,18 @@
 
 VERSION {
         /*
-         * The kernel's vdso32.lds.S attempts to export
-         *     __kernel_sigtramp_rt32
-         *     __kernel_restart_syscall32
-         * except that those symbols don't exist.  The actual symbols are
-         *     __kernel_sigtramp_rt
-         *     __kernel_restart_syscall
-         * which means that nothing is exported at all.
+         * The kernel's vdso32.lds.S also lists __kernel_sigtramp_rt32
+         * and __kernel_restart_syscall32, but those symbols don't exist.
+         * The actual symbols are __kernel_sigtramp_rt and
+         * __kernel_restart_syscall, so neither is exported.
          * QEMU handles syscall restart internally, so we don't
          * need to implement __kernel_restart_syscall at all.
          */
-        LINUX_5.18 {
+        LINUX_6.11 {
+        global:
+                __vdso_gettimeofday;
+                __vdso_clock_gettime;
+                __vdso_clock_gettime64;
         local: *;
         };
 }
diff --git a/linux-user/hppa/vdso.so b/linux-user/hppa/vdso.so
index 68baf80fd3943cc2d847744f13637810788fafc1..d4be99cbc569f389e5b70c1bb14a498cd2d8ec9f 100755
GIT binary patch
delta 1216
zcma)+O-L0{6vuye-pqT?mz6K9G(|<FBE%F-gchlNP+_H|;L2yInSJ<5Ev(Ix2y$Vd
zUIK|wAr}@d+$C*t(I#o(E}<4iLT>t61d-LmnYph-Ty%!Z-2XXu?mhQ^{%5A6<LQI>
zR%m>vu-dU_!5+Gl?Ti2;Lj!xGi(r{S5l}SrDkG8i<3aYb#)YxAmmlA~KeVqh{r<`k
zU=vUU*r1l<?(c74r2!6Dl|T^GAP@nXfDM4e1O9sVCs>nl*Zl=pKn@U&yY330;;#Dz
ztWiMMs{;uX*pg=I7Dxs5fIYnmpTSrZ_bad!?1@$J?<O4ZGxXkKw(*N8lZlwD6D-4V
zVv55Ccppq>&9QN2zS_Mv^``USqfBD48?D{(SbJMfPsf$E`1#heH<P}W%kh>=$;i6S
z@-qEaWo|AnE-jU#E&my|wx1AwlX<Dghp}rwy63~cvC0bU2X>n}On^!QH3O;w)C*8G
zpyoj}>l*8G!@#N?q#CGOr?G8IWu;01JYNRTE8LlrWSywt>KdO^`GWX#ohs3NfsDc>
zZc~=d!{y3Z%b#2Pn+JBvT-T{A{W_4B5OE04LbW8aXs{`XS~l46!oIj<anN8nUU0}@
z5sTok!IK837@XW+1PMd~-u(i;GKD~W*UpXFURvg+1>${bmn6JzjhO4f?iZ>opQ4Ur
z?#h>5VvSVw8mT^6BhBZsv6v^_mX@kh=c+H37RTxCXzyz4x!%<o)8$Ub@&DCWdD*%u
zqvqJjhQ^qvOh0x$sS!OA%uN|IU0SPWgSpP4TtzPh3sRP)OGQ~aEtC_H#`c=KL{|u`
zG(Fy=n+1-VR*mTXP_8p6jjg9b1u1`jC3+#06A`{;sH4N-9LMexZVSS@g7O<ugSs}H
X9}Lz4bGkR2zb&)_xMP?RlTPFh;-}OK

delta 798
zcmX|<KZ_Gl6vcmUCU15oM%iGHT?|P`1Pei<un-VYVx#V2wPLI^W<f+DR$?PN3xZ)$
z+;G1@unJaoB3SGPu&@xc*j^j|6-o%|$enrP8wTEa_r81YIqys=FUvbkFKCaCbgjP&
z{`gMSj)2kl$%%3YJoi%pD&x0HcOQDamG{2}x4x9jsgKV$ddIc~uYm)A0SaKI!{qNz
zFmC`0W)BF!#6S_K0sDYOz|ZoN-{3J!l0SeqOp@<l=F&IaOB}?lGRY5M=AgFoT-$u*
zSYs9_=kereV@qOh`RdB?lO4^@GL3%wx6f!@rC81LU3F9Z^z4C)=}KoYhyBxTd;?}p
zXOfct&FZcqeREFY!jkmOS@}?CY$|Q#>8BMi6Nd{9PaW2IwY|!w$$`TvpW+3F=MIM%
zRw8LUayX^uXHu&Ko{psls=4muv8|W=oeWU|T6+4*w!7(F_e|^Hs}~l%Ea`SWyUE^R
z(-p|xWiVJh-?_QEA=iTY#kGr<uk@~~)Uv$r)r=$z>rw11(2#amw-c=<>tQRJss&Qz
z;;>d!`l$pBnJV0K2CB(Bg>&_V`b=hFT@~|?YSfDU`&2GOwW3l^Y0u<dRI`4p{3JRW
csL9O@*^QckZ2;TyIcgrVFMvlmo!kQd024=aUH||9

-- 
2.54.0


