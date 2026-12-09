Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39796606A32A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 20:45:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vux2gDVw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbOWo-0002mh-Ej; Wed, 09 Dec 2026 15:44:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xbOWf-0002lL-Ms
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:44:34 -0500
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xbOWe-0008HS-00
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:44:33 -0500
Received: by mail-yx1-xb12c.google.com with SMTP id
 956f58d0204a3-67db5e13b0cso1471349d50.3
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 12:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796849071; x=1797453871; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=n7pClLLvy5LU7Mg1jmtTblWh2ynLkSI+jtjgACJHu/8=;
 b=vux2gDVw5bXB8vY6YZ0/M5KoMGlTIRqCy+Mc0sOqkMwkxs3DOJdorJ38HkV/xbLGW2
 kObjS2DQcOSw+i3ivLZxZkvMWyZBze4+8BcccdHWHPeWp+jyQC+JirZT4Lzbe9nVjnMj
 5Zf6onFwj7sfBrd3V2k88USMDoeP42iqpz/a3NpaOCZVk0uuRoY/liYdb6i0+MC/Aklb
 I4jggg2Htlb2XwafkS7QKhQICJOTyEvtcb5pwLFzGpbvscW9NdckqN0ckIztMs04JxCk
 xzLGkfih8Ba3X1kiN1ugzjgiDB+vVPQFFGNbBfHEairinwO2MUemXe9QyhvrFInytCsr
 sVjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796849071; x=1797453871;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=n7pClLLvy5LU7Mg1jmtTblWh2ynLkSI+jtjgACJHu/8=;
 b=of4vwnhM7UhaTVLHVEhP+61WygMhoYfopN5BY/oji2jkC/w6MydP99pIAga1JlbAu3
 2jI9aAzbfh/r0FReSho5jd/wIBRAog0sKa8dAl85LR3QqL2n25e7ZP1APp63BBAza9I8
 6DhrnU+4DEBjElvZpp215/KtM3Pnjs/VYWn2hAhC8wQpdrq3FIGlsfqs/mEUsa9YIBmk
 tYgFgtO5nu2KjD29jbkIdaJUG1s20QTP2f8XNNlFV7NAu98OzYdp7c2ZMIauZ4a+b9eX
 eAuDtJ3OKGKJBzVmvh3q+PhT0mhzZGKp4OMSUjgtn30t5F/ViIXY+zoEP/PaVmSuIaQ0
 NJ4g==
X-Gm-Message-State: APuU4Z/+klSRji6plO1dk9zyMBN7AxuURQtk8xfjqzhpREK//dREGnWe
 lIqPw9nW2RxbqDSFbwmatcqsQVedUFuRXWod8tubHe979xVJHlEKptl6
X-Gm-Gg: AZFdTZcHQboHpT1sLRUKQYGD1DnZFTD5I54CYP7i6WvMJKVW+J3jqTDL9Bq2bmt4qaZ
 ENsvVlaOYdOMOEsdMMrTaoMfvxNCHhTJtPwJ29EhqU+icM6NQ5JYdebEFjhArzRD85rvfhL3iN/
 K6aZCCIQWp4OtuG/HucIHu8EgHspThvczl026RXqhDFiaFYxn5rJdHLVp6Wwp8LENO9sbqQ03/H
 lNnTaJyDsToAWbzN2oRcQqH6foUN1bYQ92WJo53VhztZueJdO3qjqglbOfzbrvk4T6js4+cR8TV
 MxQVWsPyWMGMvgvu+vCf/2MWx2nfmE7MMRF+P0JD6uhNMwIDKZja2W5XZmVTpA/Qqs8JVtFv4+o
 jBhd8kknQlu/znGCLZasZYtaFiu4Dw4RULwc80XXpIrGzITJe3A+7pNWQ21RudfaQ6rTnRFv/d5
 Q7eRlnKKQqLoGzolEnj0LoYEJpwGlrIm+FVC10T1YoUH83Yg5ZG3qEe+C1AA8JGp4pqLP/ZASYl
 q1pglg9NLjfVsVAPuuQSM8eAJra/6Q9sJYhPLXCAXpURIzJPv0Pd6N+S8jljWTJ/GzDGC1OHqYj
 ka1/ivkPQ+d5IRr4yB/EPoE/BkqqDbPeXF/dOEA79siGXzV2liV8lCRdz4NxsemNB6xE2p0K1hq
 vljtW7cxJkV36DUJ1B4Oj85aUYWtkrp5niffUxbtUeg==
X-Received: by 2002:a05:690e:400e:b0:67d:ba77:6efa with SMTP id
 956f58d0204a3-6802dab9b78mr1505547d50.59.1796849070437; 
 Wed, 09 Dec 2026 12:44:30 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-6802caf3b59sm1845626d50.14.2026.12.09.12.44.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:44:29 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 09 Dec 2026 15:44:28 -0500
Subject: [PATCH 1/3] linux-user/hppa: export the vdso's clock functions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-hppa-user-stack-v1-1-63dc65238620@gmail.com>
References: <20261209-hppa-user-stack-v1-0-63dc65238620@gmail.com>
In-Reply-To: <20261209-hppa-user-stack-v1-0-63dc65238620@gmail.com>
To: qemu-devel@nongnu.org
Cc: Laurent Vivier <laurent@vivier.eu>, Helge Deller <deller@gmx.de>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Paolo Bonzini <pbonzini@redhat.com>, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4552; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=1y6YfClaJ786FC+x+csjOrLkhp6wQaLdouQTSs0/Ypk=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIl967eWvkmO0t1weTT+2//aZ2uWb9qmqG7/P+zzs33+
 y5IMj207vjIwiDGxTBTTJElbr0iy6y2HUt9Tkv/gpnDygQyRFqkgQEIWBj4chPzSo10jPRMtQ31
 DIEMHaN4iJweg0ZmcXFpapFuWkGRQ15+SWJJZn5esV5+QWpeQXqBXlpmWklGRn5RcSrQCL281BJ
 TV0c3I0MDE0tHCzMnC0dTE2dnJ0MnN0dHZ1cnI0tzEwNnS0cTV0tzBi5OAZhrjhxmZDgnLbmru0
 9WxyCMSax0+mwNu8kaM2bKxEWb7zyfo/+Pcz7DPx37Sk3hN8WbrK5v6GiXLAgs2jJ55/H4m+55R
 zcUfvyzmRUA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12c;
 envelope-from=mattst88@gmail.com; helo=mail-yx1-xb12c.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNWANTED_LANGUAGE_BODY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since Linux 6.11 the parisc vdso exports __vdso_gettimeofday,
__vdso_clock_gettime and __vdso_clock_gettime64 under LINUX_6.11,
each a plain syscall. Export the same.

glibc looks up __vdso_clock_gettime64 at startup. On hppa, taking a
function's address makes a function descriptor, and glibc maps a page
to hold them, so a guest now gets the same mappings as on a real
machine.

Signed-off-by: Matt Turner <mattst88@gmail.com>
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
zcma)6O-xfk5T1Q~@AXGiYN~=Ilu)9?GzbYcBpxjI6E&!)kZ_`CsaR2}fCjyk7!x^Q
z(y}pWj1dw&RKuY+i5EF|k$B)Hi5_Ysu^0aiCPviy&Gr?0;NUc0XTF))?(FPrv+h|>
zvR<>#rW!g7eSt_%4b>QFB1)&G_PBFIngt5L8A!dZO4R+lU-P_oc_#Ym)B6tx_l7+8
zRu3b#31|m&B9V_5{(Q&UN^k=@1Z~2fgmwXazy^Thwqkza7xFUkLg6=j8c+*3z*nIK
z^jEka!j|1)e}V)y;xa3?0MNU^vt|4YY$a|ge1owS@yF1m{2#?A@6Ht}%`Q~GCfGw&
z!Vb=3&M=IyphFf>3$ort+Bm<|QMfzzcKE=fY6^$14~)jcgVC|E*yU*a{J_~8C12!H
zJTg>@tm_Q6%6FoAbFitU1)HD*^_kYTA8%)_YS2iyKF(YP^C%yYI<fHD_JKD7d=EIW
zK##>d&<4B&I)NpiUv_F=dZx;L0h#dMJWaZ;32y~ofV!b7=y8Di%))sA;0jRg3xQu?
zpFAa+<%F%OVTEo{tA`%sLkn8b*65#Y+sQVPz4DE%E|J7i?lZR<B69o<qB;zow>V!H
zL=6|mF<6R+_#52L+8P$-4vS}4gF7vrvp5eV#BEb&K>|-EM3;ATpIcXDfpXN(-e-Dq
zA_v04YrEl`gs#NYa#E~RyC{xc0`WBbrO}h%*)skV92d0~e*s&G8r?{w{p7ihi!DuY
z8jTH(M8~d;42NaVh#mXi84I?qJ7v^)^h8f@n5RrWF+Pj5Oq)I@PODyNms~J?Mvjjn
zS4_VX%~u!DC@bx?F7CbRf3s|38Uh8VPxdp#GgVL3B`57Z1AW&ra?b8|=3oI7kjqHp
uelx_8X-BQ0PoNFb@7QJX-;hYkE=Rp-b|HIFjyvkN*>}La4U~jmBK-y8r_>4n

delta 798
zcmXw1&ubGw6rS15q&sVrE-uny*er?QL9kIM6hxGGQCmD!j3<AjAfixD#fx+cf}toj
zyni5g3ZA@);30p22M>ZCyz9kZ2PKHQe&6iwW50Rxy_tFQ-nTQ3UqpLtuihOU=^1~j
zls~%DG()A-aP)X7T2aa?p<)E%(VK<454`^JyI+G_UmE)4hi4o8V>^RaSUUh{pawVD
z%>Vs_e+_QnKf>4HGx!ilfPKI`;1~PzKe$V6=J{X5JoxX3|CSrNcTpWg$XTTFADGNa
z%IiFUzOsrlhO1Qsxb^%=x+9slcxCzc3G`H*)L7N~cTY1fTWkVFK8~K!;isqf%Qd*7
z7Jb-1g*nT|F1-dnlZOAza2BKJvy#;o;LphWTDqMf%0BVY^q3<Eq@w8wM{w2)bFz^`
zGRG+&`JAJWrQ|`u*|J-=C3o#%Kc$969?N0^YR;KFGOftpE0}7)cNl$Xx;=Lm0iIn)
zkZ)lgH*nMKs&-xchi$~1x&Ja4te#uBxw;`&>s#U4g-e(F*C@3t&VAKG34)f*a2`;p
zbc2=|Gn=dj9gF^*2C-y860&_KK`IkcbnhNeB5z62yc3`%GbBMaPf62uEDGmah5YAj
t60&92_Dt^C#P}Ke6MMAoPjUXbOl`YvQf%Lq&$fNYJje7QP?>uI{{a(6bY1`e


-- 
2.56.1


