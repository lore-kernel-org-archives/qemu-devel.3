Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E0E606A337
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SqUOb8qN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYhmk-00054v-GZ; Wed, 02 Dec 2026 05:42:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xYhmg-00053F-FY
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 05:41:58 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xYhmf-0008Kb-48
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 05:41:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796208117;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=+GBm/bNNVeUPEg4fifmfIJOMcrbLtnRJ0unIRmkQ1Pk=;
 b=SqUOb8qNt+78HV0Rr9aTBni7yftcz00e/TDmzyjKQ1dNUGJo5bcpRVBz4i54GLo8mtx+LT
 4al8JVYG3cUxzwY030i6VVCt2UMB1fktngahjHzgPOz4mxLovlV7NVA+Aexsk35MJpjYEe
 gbSVU13VdtUTek9/huHfZ7G7oSKF4a8=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-310-dmSUPkfcOJatfOyXq63xhg-1; Wed,
 2 Dec 2026 10:41:51 +0000
X-MC-Unique: dmSUPkfcOJatfOyXq63xhg-1
X-Mimecast-MFC-AGG-ID: dmSUPkfcOJatfOyXq63xhg_1796208110
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 6291B1978F7C; Wed,  2 Dec 2026 10:41:50 +0000 (UTC)
Received: from circe.redhat.com (unknown [10.44.48.27])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id DAFA8197758B; Wed,  2 Dec 2026 10:41:48 +0000 (UTC)
From: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>,
 Yoshinori Sato <yoshinori.sato@nifty.com>
Subject: [PATCH for-12.0 4/7] target/rx: Drop unused TCG global cpu_psw_pm
Date: Wed,  2 Dec 2026 11:41:35 +0100
Message-ID: <20261202104138.612069-5-clg@redhat.com>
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

cpu_psw_pm is allocated with ALLOC_REGISTER(psw_pm, "PSW(PM)") in
rx_translate_init() but the translator never reads it. clang 23
reports it as unused:

  ../target/rx/translate.c:68:28: error: variable 'cpu_psw_pm' set but not used [-Werror,-Wunused-but-set-global]
  1 error generated.

Remove the global and its allocation.

Cc: Yoshinori Sato <yoshinori.sato@nifty.com>
Signed-off-by: Cédric Le Goater <clg@redhat.com>
---
 target/rx/translate.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/target/rx/translate.c b/target/rx/translate.c
index 1bacc7adf929..bdaa415db167 100644
--- a/target/rx/translate.c
+++ b/target/rx/translate.c
@@ -65,7 +65,7 @@ const char *rx_crname(uint8_t cr)
 /* global register indexes */
 static TCGv_i32 cpu_regs[16];
 static TCGv_i32 cpu_psw_o, cpu_psw_s, cpu_psw_z, cpu_psw_c;
-static TCGv_i32 cpu_psw_i, cpu_psw_pm, cpu_psw_u, cpu_psw_ipl;
+static TCGv_i32 cpu_psw_i, cpu_psw_u, cpu_psw_ipl;
 static TCGv_i32 cpu_usp, cpu_fpsw, cpu_bpsw, cpu_bpc, cpu_isp;
 static TCGv_i32 cpu_fintv, cpu_intb, cpu_pc;
 static TCGv_i64 cpu_acc;
@@ -2297,7 +2297,6 @@ void rx_translate_init(void)
     ALLOC_REGISTER(psw_c, "PSW(C)");
     ALLOC_REGISTER(psw_u, "PSW(U)");
     ALLOC_REGISTER(psw_i, "PSW(I)");
-    ALLOC_REGISTER(psw_pm, "PSW(PM)");
     ALLOC_REGISTER(psw_ipl, "PSW(IPL)");
     ALLOC_REGISTER(usp, "USP");
     ALLOC_REGISTER(fpsw, "FPSW");
-- 
2.56.1


