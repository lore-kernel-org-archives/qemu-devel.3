Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5DEA606A689
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:42:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=diQkYqVl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYhmq-00057N-So; Wed, 02 Dec 2026 05:42:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xYhmj-00054g-89
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 05:42:01 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xYhmh-00007J-Om
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 05:42:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796208119;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=VVE87dGShvW7RwOdL2Livt5VJVjV/2G2TKZN8K4Y9aI=;
 b=diQkYqVlqePmtNnjvSLVEkCuzYXz8WNXekRKrj2qeMZXEPYssh/Yd7TDuVsG5L8EEreDrs
 RUzrrsZBZJE+5EHWjQcF1JIxt+5iKGWMK//2JpJV+z5EdEowUC1Vs9i6S77VsQlnmD57Y7
 k/GlHHfMdAIlsanks/G9pwRMrGl5yig=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-568-dQKj0OWSNl2O0asGJVoU7Q-1; Wed,
 2 Dec 2026 10:41:57 +0000
X-MC-Unique: dQKj0OWSNl2O0asGJVoU7Q-1
X-Mimecast-MFC-AGG-ID: dQKj0OWSNl2O0asGJVoU7Q_1796208114
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 7FBB81933357; Wed,  2 Dec 2026 10:41:54 +0000 (UTC)
Received: from circe.redhat.com (unknown [10.44.48.27])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 1944C197758E; Wed,  2 Dec 2026 10:41:52 +0000 (UTC)
From: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>,
 Helge Deller <deller@gmx.de>
Subject: [PATCH for-12.0 6/7] target/hppa: Restrict cpu_srH to system emulation
Date: Wed,  2 Dec 2026 11:41:37 +0100
Message-ID: <20261202104138.612069-7-clg@redhat.com>
In-Reply-To: <20261202104138.612069-1-clg@redhat.com>
References: <20261202104138.612069-1-clg@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.133.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 5
X-Spam_score: 0.5
X-Spam_bar: /
X-Spam_report: (0.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

cpu_srH is only used by load_spr() and space_select(), and both
routines are compiled only for system emulation. In a linux-user
build, clang 23 reports:

  ../target/hppa/translate.c:261:17: error: variable 'cpu_srH' set but not used [-Werror,-Wunused-but-set-global]
  1 error generated.

Guard the global with CONFIG_USER_ONLY.

Cc: Richard Henderson <richard.henderson@linaro.org>
Cc: Helge Deller <deller@gmx.de>
Signed-off-by: Cédric Le Goater <clg@redhat.com>
---
 target/hppa/translate.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/target/hppa/translate.c b/target/hppa/translate.c
index ab3505f9c973..d50231996993 100644
--- a/target/hppa/translate.c
+++ b/target/hppa/translate.c
@@ -258,7 +258,9 @@ static int pa20_d(DisasContext *ctx, int val)
 /* global register indexes */
 static TCGv_i64 cpu_gr[32];
 static TCGv_i64 cpu_sr[4];
+#ifndef CONFIG_USER_ONLY
 static TCGv_i64 cpu_srH;
+#endif
 static TCGv_i64 cpu_iaoq_f;
 static TCGv_i64 cpu_iaoq_b;
 static TCGv_i64 cpu_iasq_f;
@@ -312,9 +314,11 @@ void hppa_translate_init(void)
                                            offsetof(CPUHPPAState, sr[i]),
                                            sr_names[i]);
     }
+#ifndef CONFIG_USER_ONLY
     cpu_srH = tcg_global_mem_new_i64(tcg_env,
                                      offsetof(CPUHPPAState, sr[4]),
                                      sr_names[4]);
+#endif
 
     for (i = 0; i < ARRAY_SIZE(vars); ++i) {
         const GlobalVar *v = &vars[i];
-- 
2.56.1


