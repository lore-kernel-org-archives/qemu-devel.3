Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC9FF606A335
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ka8dG1o2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYhme-00051x-ET; Wed, 02 Dec 2026 05:41:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xYhmb-0004yK-7f
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 05:41:53 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xYhmZ-0007sP-OT
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 05:41:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796208111;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=NLr1rCFoOL/WRW+W3mEhlBuwSv1rqNm0D6q1JV79KEg=;
 b=Ka8dG1o2WP+p0UFKSoosGzvTEozxL4fnx+qn5NSqhWJmOXK897wPobpyhjYs+eUY5AcgL3
 /1jnFamT0VyqqBLSrH3ZnOtxEJFb3mTGlVK44xkimqKLzVo9WZjUWzEIGzF28mHO3ULx/H
 Fz71ZdCLVOACKBXDrV51Yksxt1NEZS0=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-557-RDC8LH56OcimNSsxoV-o7g-1; Wed,
 2 Dec 2026 10:41:49 +0000
X-MC-Unique: RDC8LH56OcimNSsxoV-o7g-1
X-Mimecast-MFC-AGG-ID: RDC8LH56OcimNSsxoV-o7g_1796208108
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 6E858196F74E; Wed,  2 Dec 2026 10:41:48 +0000 (UTC)
Received: from circe.redhat.com (unknown [10.44.48.27])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 076BE197758E; Wed,  2 Dec 2026 10:41:46 +0000 (UTC)
From: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>,
 Stafford Horne <shorne@gmail.com>
Subject: [PATCH for-12.0 3/7] target/or1k: Drop unused TCG globals cpu_sr and
 fpcsr
Date: Wed,  2 Dec 2026 11:41:34 +0100
Message-ID: <20261202104138.612069-4-clg@redhat.com>
In-Reply-To: <20261202104138.612069-1-clg@redhat.com>
References: <20261202104138.612069-1-clg@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.129.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 5
X-Spam_score: 0.5
X-Spam_bar: /
X-Spam_report: (0.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cpu_sr and fpcsr are created by openrisc_translate_init() but never
used. clang 23 reports both globals as unused:

  ../target/or1k/translate.c:80:17: error: variable 'cpu_sr' set but not used [-Werror,-Wunused-but-set-global]
  ../target/or1k/translate.c:90:17: error: variable 'fpcsr' set but not used [-Werror,-Wunused-but-set-global]
  2 errors generated.

Remove both globals. This also drops the "sr" and "fpcsr" entries
from the "-d cpu" TCG register dump.

Cc: Stafford Horne <shorne@gmail.com>
Signed-off-by: Cédric Le Goater <clg@redhat.com>
---
 target/or1k/translate.c | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/target/or1k/translate.c b/target/or1k/translate.c
index e00ef45b9b76..092a8d3bded4 100644
--- a/target/or1k/translate.c
+++ b/target/or1k/translate.c
@@ -77,7 +77,6 @@ static inline bool is_user(DisasContext *dc)
 /* Include the auto-generated decoder.  */
 #include "decode-insns.c.inc"
 
-static TCGv_i32 cpu_sr;
 static TCGv_i32 cpu_regs[32];
 static TCGv_i32 cpu_pc;
 static TCGv_i32 jmp_pc;         /* l.jr/l.jalr temp pc */
@@ -87,7 +86,6 @@ static TCGv_i32 cpu_sr_cy;      /* carry (unsigned overflow) */
 static TCGv_i32 cpu_sr_ov;      /* signed overflow */
 static TCGv_i32 cpu_lock_addr;
 static TCGv_i32 cpu_lock_value;
-static TCGv_i32 fpcsr;
 static TCGv_i64 cpu_mac;        /* MACHI:MACLO */
 static TCGv_i32 cpu_dflag;
 
@@ -101,8 +99,6 @@ void openrisc_translate_init(void)
     };
     int i;
 
-    cpu_sr = tcg_global_mem_new_i32(tcg_env,
-                                offsetof(CPUOpenRISCState, sr), "sr");
     cpu_dflag = tcg_global_mem_new_i32(tcg_env,
                                        offsetof(CPUOpenRISCState, dflag),
                                        "dflag");
@@ -124,9 +120,6 @@ void openrisc_translate_init(void)
     cpu_lock_value = tcg_global_mem_new_i32(tcg_env,
                                         offsetof(CPUOpenRISCState, lock_value),
                                         "lock_value");
-    fpcsr = tcg_global_mem_new_i32(tcg_env,
-                                   offsetof(CPUOpenRISCState, fpcsr),
-                                   "fpcsr");
     cpu_mac = tcg_global_mem_new_i64(tcg_env,
                                      offsetof(CPUOpenRISCState, mac),
                                      "mac");
-- 
2.56.1


