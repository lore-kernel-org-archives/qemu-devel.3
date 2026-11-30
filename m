Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C2B606A33C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:01:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eJxEoIUd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXz78-0003dt-7g; Mon, 30 Nov 2026 06:00:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXz76-0003cb-98
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:00:04 -0500
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXz70-0006vJ-Jq
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:00:03 -0500
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3b0e0e65adbso4570425a91.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 02:59:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796036397; x=1796641197; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5dkgBkzotOmwHpS/2o2UfHcsbB8MGZHLqzVoUmfulMU=;
 b=eJxEoIUdkTd5MxSF7uKFjeLUk9t/UceR3yMiEYHTQbc+U768en6hvxNfWVio7G1hFH
 RhvwlQPuRrtX2bKP3j02Lht+vwg9pFw4Y6N6/g92JF+TIxMbsVLxJDdBcnfCv2iHgun0
 I2Fi9Yg3fLD1XYiTpLH5+IRhC+DICE1PHGftWIlPPDjLSHE8MFJiVLNwvEdVlHMbHR/6
 kL5tA9LyGtgCefXehLl2DcO1jjffR2RdaqrYbandl7/DgomgNCYVgIcWULpazGXCDxt6
 OBkZ1vVG2jPbb7s2fo//c3H3/JbCedioWcTkN3r/8TXLgmZN8Oi8oyhpwGTgV2gQOgRT
 NMmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796036397; x=1796641197;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5dkgBkzotOmwHpS/2o2UfHcsbB8MGZHLqzVoUmfulMU=;
 b=ljp6Bake5FtOYDtaad9+rH31e8HeSCmpO+2WdlZ/msbbA7R/IdbjfD3FG5sF7NhUPm
 Qzihmyrf0gXpajIobIkZiarviQzaw/CnvwM3L0N6w2AEFJLpa8qGff+CNEtZ1lDOoNjr
 WXdwU1KnKIU8dhcu5vmpf8BfOB5EeMYWzn1UuUaHW79pTjVphQ2EYxlwyybP9yf/X7Ay
 q3Ih71zY7CN3dBoDn8BnS7k3ee0gKpfdsEioupyAP9IrgR14Ji2HGdtfpSrKjUL4ep80
 fBLZ8LOjfMG9pbOvGU/zo8stvdfVNMX7apE+MFGJkEguJinnBZCOGxeqj5S4Dx7tkRMZ
 8AUQ==
X-Gm-Message-State: APuU4Z94LGa9MMQ71CwYF+x4R0glBsrjl6cN/eSbYDaEC1qD0uFe64VH
 ln9QFn+rH6AmAZW7UDmr0M54qfT45NDSkEQVyllSOtOCoc3gDDYtIahi
X-Gm-Gg: AZFdTZfhki7S7yuMLbfJipRRog0iTRXy2nBBwHZQz5jl+0+p0onWZkBZYx5BkLmqhVV
 zm/6gvaxbt/WqerrKcG9Bcy3K9a6eqo12MRbQ4hPluD8mkLie3bxHOhWAkWzU4TgV0rx08IHqN2
 V2K+gvhT+ktWeN0nn2iO8gD0l3KAxhdYWUO2xglYcfeT0p2S74CA62PEB4TfueJaLQpB6j+pw0f
 RnpyxnXwl3nUxfIKDVV0e+8pikZxesLQqqEPnU8f7ZbZO2SbbztzI91LMOitt/fLCQG172HB4NE
 KBfTqkxcEeK1yEitTTFG7iJDMCv+LxsTM/kjYBb2tmGSgsy/Wl/xa49e7dEIsrBtm7Ttzo6PavH
 MScfS1pcUIHha+9vEMwo1P/UuMT5ryAk/BGVtDyPXyXWCF3nq2N35lKJatxLrIG6i6FybC7tLy3
 2Yq2KKa3ZUIu92kk0qTFg9EDhg2H1di/1SfRv/IG5EuTjzCDkuqNILt2WWj6+6UdJj4u/fm2qg7
 zPsBxNLN8v0pNfDDfrQdqNkmH6vqNyEkhI43T35/WlfSg9pz1IrOnpSS1Ueevu/YWIcqjdwS+Wk
 3552AcIrWtSkqjSBGaq/7Bd9QN6RdQgmgkc6i4UDitrPr6HYlIlry+wRSf9jUCoceQw7Ugl4x2J
 a5W5p4qKCKThshqIJgePb5SAooj3SjZ4=
X-Received: by 2002:a17:90b:57c3:b0:3b5:4162:368e with SMTP id
 98e67ed59e1d1-3b5416239c5mr10689762a91.25.1796036397306; 
 Mon, 30 Nov 2026 02:59:57 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41ad0b52dsm55899075a91.5.2026.11.30.02.59.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 02:59:56 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 10:59:55 +0000
Subject: [PATCH 3/3] hw/tpm/tpm_tis_sysbus: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-b4-tpm-resettable-v1-3-8222931a1f92@gmail.com>
References: <20261130-b4-tpm-resettable-v1-0-8222931a1f92@gmail.com>
In-Reply-To: <20261130-b4-tpm-resettable-v1-0-8222931a1f92@gmail.com>
To: qemu-devel@nongnu.org
Cc: Stefan Berger <stefanb@linux.vnet.ibm.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
tpm_tis_sysbus_reset_hold().

Also drop the void return statement on tpm_tis_reset().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/tpm/tpm_tis_sysbus.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/hw/tpm/tpm_tis_sysbus.c b/hw/tpm/tpm_tis_sysbus.c
index 0afb52c..1962498 100644
--- a/hw/tpm/tpm_tis_sysbus.c
+++ b/hw/tpm/tpm_tis_sysbus.c
@@ -83,12 +83,12 @@ static enum TPMVersion tpm_tis_sysbus_get_tpm_version(TPMIf *ti)
     return tpm_tis_get_tpm_version(s);
 }
 
-static void tpm_tis_sysbus_reset(DeviceState *dev)
+static void tpm_tis_sysbus_reset_hold(Object *obj, ResetType type)
 {
-    TPMStateSysBus *sbdev = TPM_TIS_SYSBUS(dev);
+    TPMStateSysBus *sbdev = TPM_TIS_SYSBUS(obj);
     TPMState *s = &sbdev->state;
 
-    return tpm_tis_reset(s, false);
+    tpm_tis_reset(s, false);
 }
 
 static const Property tpm_tis_sysbus_properties[] = {
@@ -140,13 +140,14 @@ static void tpm_tis_sysbus_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     TPMIfClass *tc = TPM_IF_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     device_class_set_props(dc, tpm_tis_sysbus_properties);
     dc->vmsd  = &vmstate_tpm_tis_sysbus;
     tc->model = TPM_MODEL_TPM_TIS;
     tc->ppi_enabled = true;
     dc->realize = tpm_tis_sysbus_realizefn;
-    device_class_set_legacy_reset(dc, tpm_tis_sysbus_reset);
+    rc->phases.hold = tpm_tis_sysbus_reset_hold;
     tc->request_completed = tpm_tis_sysbus_request_completed;
     tc->get_version = tpm_tis_sysbus_get_tpm_version;
     set_bit(DEVICE_CATEGORY_MISC, dc->categories);

-- 
2.53.0


