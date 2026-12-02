Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E41DB606A331
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cZygUcB3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYhmu-0005Ak-3C; Wed, 02 Dec 2026 05:42:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xYhmj-00054j-Oz
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 05:42:02 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xYhmi-00009I-4A
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 05:42:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796208120;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=jyiP4ikrmsOO1EQPCmw/H6zrhE3n2C/X6tkH/Fwa+KU=;
 b=cZygUcB3klhaq9JkN9PoGwDVPfWYdCs8OOwEfnnuzIUR2kOgjNOD4d1QfhQzP4rNm7aDaf
 OHb8JNuxL4RkHX0f6s3BW4Q11+axqO0ZQA5sqsv+HtWB8HJjBA4keDaWrbv0W4OPq9szw3
 OsTWGiwvZioGF/KKP6vEk9NY/pk3aVs=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-623-MPWycwfnMB2YAvXr_0CFcA-1; Wed,
 2 Dec 2026 10:41:57 +0000
X-MC-Unique: MPWycwfnMB2YAvXr_0CFcA-1
X-Mimecast-MFC-AGG-ID: MPWycwfnMB2YAvXr_0CFcA_1796208116
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 25B1C182A109; Wed,  2 Dec 2026 10:41:56 +0000 (UTC)
Received: from circe.redhat.com (unknown [10.44.48.27])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id EB6A1197758E; Wed,  2 Dec 2026 10:41:54 +0000 (UTC)
From: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
Subject: [PATCH for-12.0 7/7] target/tricore: Drop unused TCG globals cpu_PCXI
 and cpu_PSW
Date: Wed,  2 Dec 2026 11:41:38 +0100
Message-ID: <20261202104138.612069-8-clg@redhat.com>
In-Reply-To: <20261202104138.612069-1-clg@redhat.com>
References: <20261202104138.612069-1-clg@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.129.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cpu_PCXI and cpu_PSW are created by tricore_tcg_init_csfr() but never
used. clang 23 reports both globals as unused:

  ../target/tricore/translate.c:48:17: error: variable 'cpu_PCXI' set but not used [-Werror,-Wunused-but-set-global]
  ../target/tricore/translate.c:49:17: error: variable 'cpu_PSW' set but not used [-Werror,-Wunused-but-set-global]
  2 errors generated.

Remove both globals. This also drops the "PCXI" and "PSW" entries
from the "-d cpu" TCG register dump.

Signed-off-by: Cédric Le Goater <clg@redhat.com>
---
 target/tricore/translate.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/target/tricore/translate.c b/target/tricore/translate.c
index 8cd6b58f66be..4c9d416243bf 100644
--- a/target/tricore/translate.c
+++ b/target/tricore/translate.c
@@ -45,8 +45,6 @@
  * TCG registers
  */
 static TCGv_i32 cpu_PC;
-static TCGv_i32 cpu_PCXI;
-static TCGv_i32 cpu_PSW;
 static TCGv_i32 cpu_ICR;
 /* GPR registers */
 static TCGv_i32 cpu_gpr_a[16];
@@ -8519,10 +8517,6 @@ void cpu_state_reset(CPUTriCoreState *env)
 
 static void tricore_tcg_init_csfr(void)
 {
-    cpu_PCXI = tcg_global_mem_new_i32(tcg_env,
-                                      offsetof(CPUTriCoreState, PCXI), "PCXI");
-    cpu_PSW = tcg_global_mem_new_i32(tcg_env,
-                                     offsetof(CPUTriCoreState, PSW), "PSW");
     cpu_PC = tcg_global_mem_new_i32(tcg_env,
                                     offsetof(CPUTriCoreState, PC), "PC");
     cpu_ICR = tcg_global_mem_new_i32(tcg_env,
-- 
2.56.1


