Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F02E606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 14:43:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TORq8iPY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbIsS-0001T3-FK; Wed, 09 Dec 2026 09:42:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbIs3-0001A0-QZ
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 09:42:18 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbIrz-0000h2-Ro
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 09:42:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796827331;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=xw5HsiTD0wiuy+Gr7dHGulItEeO5xOGbRkQZE8XNutM=;
 b=TORq8iPYxLnC7Oco+wrI91vtkBcj40J7GG9ItMnnD5sulkDogT73Z2+J4JjkV7+k9k6yMH
 //DI0hnIZtXWANeTB9pkD6/m9S5GfEcmUUKmdiPmTRTBU/yh6boG5DOnAfgMmaI+UoPjdi
 oAs/idKWO0nzSuxQSNJWGPqNvJc0Krk=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-385-XYUwJlwcMHy90_op3kuMcw-1; Wed,
 9 Dec 2026 14:42:00 +0000
X-MC-Unique: XYUwJlwcMHy90_op3kuMcw-1
X-Mimecast-MFC-AGG-ID: XYUwJlwcMHy90_op3kuMcw_1796827315
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 5C93D1801362; Wed,  9 Dec 2026 14:41:55 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 47B2D19560B8; Wed,  9 Dec 2026 14:41:53 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Wed, 09 Dec 2026 17:57:59 +0400
Subject: [PATCH v4 06/17] target/i386: fix FPU tag word in GDB register
 read
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261209-query-reg-v4-6-ede1d5c5856c@redhat.com>
References: <20261209-query-reg-v4-0-ede1d5c5856c@redhat.com>
In-Reply-To: <20261209-query-reg-v4-0-ede1d5c5856c@redhat.com>
To: qemu-devel@nongnu.org
Cc: "Dr. David Alan Gilbert" <dave@treblig.org>, 
 =?utf-8?q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Zhao Liu <zhao1.liu@intel.com>, Peter Maydell <peter.maydell@linaro.org>, 
 Chinmay Rath <rathc@linux.ibm.com>, Nicholas Piggin <npiggin@gmail.com>, 
 Glenn Miles <milesg@linux.ibm.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, Max Filippov <jcmvbkbc@gmail.com>, 
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org, 
 Paolo Bonzini <pbonzini@redhat.com>, Laurent Vivier <laurent@vivier.eu>, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Artyom Tarasenko <atar4qemu@gmail.com>, Helge Deller <deller@gmx.de>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Warner Losh <imp@bsdimp.com>, Kyle Evans <kevans@freebsd.org>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Richard Henderson <richard.henderson@linaro.org>
X-Developer-Signature: v=1; a=openpgp-sha256; l=4417;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=Hojl/DhPG82EXtaycTHd8VJ3t4jtZL3wOL9U1aQFS2c=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGWiYThNFG+IONXaPQ2lhklCWDCnNO2scgLCGp
 A8P6jfzcZmJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxlomAAKCRDa6OEJdZac
 5SQiD/0R+vYQViKcI86V9B/CHaQalUMp+od466aM++YzrAk0ZhNHFss/onChMl67M4Jnfi6LaKU
 Xwt5mEg2uLDktXrAkLlXAinNk87q4Jh44KjVj55YDH1dFJ5Axw/QM/hPZgruKwazLZYkfMiKPzy
 UxcDagsUa4B3ZABbe878WlrZ+m/O9fX5X9ZsPtcajfCsj6a5Cqb4q546MErR2uKscSY5fyFDDD8
 JuIudYN/uu4ZYl7FUBYiWft/wOjO2TNBoHLmsdrD81TO0dRyYjWwIaTCfXiemwcDuCznfgdqoQw
 XJs+XA0FNOyUzW7C4bsckMPrgDOkRe4R8Ige8v5gh+O9YdCF6O30OwUtREh/k5+jI+GfEHGC9A0
 ZouZLDH85aoKum/IDJ81Ie7gKtLJNxd0n1yhvHKz5CQoXHNr5rj0w51XDRDgC25uSHv2hu+V8bK
 shylNn7bCbABjoekrJxOIqj15XJirb++FGfiWG6+76h9pys7MTpeLt4HtZNSoCG/j387VeEfjcv
 GuO43XBqi8iX2SKxUaU2Yv5upPMO05lNyxwB5V5zkaX79FTxQsCR5l/iI6P+VDtEsaod9DMoaoV
 9QuTgizKqV6Y9awiGyNCqMsCdOdJv9vB4MObsdYJc5mt86NgkuT/RnAl2QujBRObXEPXBerYoNR
 0najoaS1mVY2maQ==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GDB stub was returning a hardcoded 0 for the x87 FPU tag word
register (ftag). Factor out cpu_compute_fptag() helper. Simplify a
little bit the code by dropping unnecessary CPU_LDoubleU
reinterpretation, building the value 0..7, avoiding signed-shifting.

Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 target/i386/cpu.c            | 28 ++++++++++++++++++++++++++++
 target/i386/cpu.h            |  9 +++++++++
 target/i386/gdbstub.c        |  2 +-
 target/i386/tcg/fpu_helper.c | 24 ++----------------------
 4 files changed, 40 insertions(+), 23 deletions(-)

diff --git a/target/i386/cpu.c b/target/i386/cpu.c
index 99c47210efcf..60d076d6b402 100644
--- a/target/i386/cpu.c
+++ b/target/i386/cpu.c
@@ -9402,6 +9402,34 @@ const char *x86_exception_name(int excp)
     return STR_ARRAY_ELEM_OR_NULL(excp_names, excp) ?: "unknown";
 }
 
+uint16_t cpu_compute_fptag(CPUX86State *env)
+{
+    uint16_t fptag = 0;
+
+    for (int i = 0; i < 8; i++) {
+        unsigned tag;
+
+        if (env->fptags[i]) {
+            tag = 3; /* empty */
+        } else {
+            floatx80 f = env->fpregs[i].d;
+            uint16_t exponent = f.high & 0x7fff;
+            uint64_t mantissa = f.low;
+
+            if (exponent == 0 && mantissa == 0) {
+                tag = 1; /* zero */
+            } else if (exponent == 0 || exponent == 0x7fff ||
+                       !(mantissa & (1ULL << 63))) {
+                tag = 2; /* NaNs, infinity, denormal */
+            } else {
+                tag = 0; /* valid */
+            }
+        }
+        fptag |= tag << (2 * i);
+    }
+    return fptag;
+}
+
 static void x86_cpu_reset_hold(Object *obj, ResetType type)
 {
     CPUState *cs = CPU(obj);
diff --git a/target/i386/cpu.h b/target/i386/cpu.h
index 3945e90371ba..1432cbddfe6e 100644
--- a/target/i386/cpu.h
+++ b/target/i386/cpu.h
@@ -2991,6 +2991,15 @@ static inline void cpu_set_mxcsr(CPUX86State *env, uint32_t mxcsr)
     }
 }
 
+/**
+ * cpu_compute_fptag - Compute the full 16-bit x87 FPU tag word.
+ *
+ * Reconstructs the 16-bit tag word from the fpregs and fptags arrays.
+ * Each of the 8 physical registers gets a 2-bit tag in bits [2*i+1 : 2*i]:
+ *   0 = valid, 1 = zero, 2 = special (NaN/Inf/denormal), 3 = empty.
+ */
+uint16_t cpu_compute_fptag(CPUX86State *env);
+
 static inline void cpu_set_fpuc(CPUX86State *env, uint16_t fpuc)
 {
      env->fpuc = fpuc;
diff --git a/target/i386/gdbstub.c b/target/i386/gdbstub.c
index c0cde26d978c..420ce845eeae 100644
--- a/target/i386/gdbstub.c
+++ b/target/i386/gdbstub.c
@@ -186,7 +186,7 @@ int x86_cpu_gdb_read_register(CPUState *cs, GByteArray *mem_buf, int n)
             return gdb_get_reg32(mem_buf, (env->fpus & ~0x3800) |
                                           (env->fpstt & 0x7) << 11);
         case IDX_FP_REGS + 10:
-            return gdb_get_reg32(mem_buf, 0); /* ftag */
+            return gdb_get_reg32(mem_buf, cpu_compute_fptag(env));
         case IDX_FP_REGS + 11:
             return gdb_get_reg32(mem_buf, 0); /* fiseg */
         case IDX_FP_REGS + 12:
diff --git a/target/i386/tcg/fpu_helper.c b/target/i386/tcg/fpu_helper.c
index ef4ca2a0c46e..7a0d9c43b5bf 100644
--- a/target/i386/tcg/fpu_helper.c
+++ b/target/i386/tcg/fpu_helper.c
@@ -2459,30 +2459,10 @@ void HELPER(fxam_ST0)(CPUX86State *env)
 static void do_fstenv(X86Access *ac, target_ulong ptr, int data32)
 {
     CPUX86State *env = ac->env;
-    int fpus, fptag, exp, i;
-    uint64_t mant;
-    CPU_LDoubleU tmp;
+    int fpus, fptag;
 
     fpus = (env->fpus & ~0x3800) | (env->fpstt & 0x7) << 11;
-    fptag = 0;
-    for (i = 7; i >= 0; i--) {
-        fptag <<= 2;
-        if (env->fptags[i]) {
-            fptag |= 3;
-        } else {
-            tmp.d = env->fpregs[i].d;
-            exp = EXPD(tmp);
-            mant = MANTD(tmp);
-            if (exp == 0 && mant == 0) {
-                /* zero */
-                fptag |= 1;
-            } else if (exp == 0 || exp == MAXEXPD
-                       || (mant & (1LL << 63)) == 0) {
-                /* NaNs, infinity, denormal */
-                fptag |= 2;
-            }
-        }
-    }
+    fptag = cpu_compute_fptag(env);
     if (data32) {
         /* 32 bit */
         access_stl(ac, ptr, env->fpuc);

-- 
2.56.1.663.g77904e546de3


