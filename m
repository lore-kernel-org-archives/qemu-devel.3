Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A9A606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jzGZpAs5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKNQ-0007W2-9K; Thu, 17 Dec 2026 17:55:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJBP-00024J-2j
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:38:55 -0500
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJBJ-0004je-5B
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:38:36 -0500
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-8a4c72951b8so819220b3a.3
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 13:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797543507; x=1798148307; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=i9nhvaLoCHlCTOlMzemv0u9BHztHblZnwWmHlsR6Hmc=;
 b=jzGZpAs5R6o+EZCKwq2zfz2CYLyEBTfmA6jsAUFDVIZSITFeYb09vg/9jlhDzIc6rM
 oc/wpZ1yA2CS3opQJFXrNyectVFej02vr5gMzSDWxSej0+heJP2u/9hu/yVBtwvj0i0Y
 4+WVVayGxkiWIj4rG5j8gV7fkfYJlUJj+W1kmcZjZWZuuCMPOUhPM2PYAJNyJ3F8GVRT
 Hk9lBitRh/KTPYBQhjtnXvMK3I7isqNYog649RDIdq+52GIctNSlRattnBzkBDxb7C6r
 T0WJWKIvEIgms6e2PDYMIrSyY7/4brtmQi6pPukpHzeG7qnNw5zeQQWT6hAPjTrIur/I
 JfXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543507; x=1798148307;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=i9nhvaLoCHlCTOlMzemv0u9BHztHblZnwWmHlsR6Hmc=;
 b=OI/9fPOubVXTMFp4rwGyJgGQV/0HanMVkCa0scJCm+Dbl59xgq/KbzhqlnGQMJqsV7
 PzxRlckYixf5HCv+ZMgkn3wn8itrAvcu+GChkMOxPR1psZbrcLkQwYAAu5jvXqTmsVvA
 3P2ADJBUdPpqCAGVJNWK/yNUeEZeuQbN7x9iADBGfPxAQMAOWwaRCYOvuZRM2nZ9UNoP
 LC0Xwj3IgXgjZz1rvtIO45X64evMMYRHHuVIB56XYbMVnXIoB90nv3c/0ryXZk3fRHe5
 5zSlGJoSAzCTMnToTu3loOv2wVR895Y/TB+e5WRFkCEbYWH4KpdE3IxCpwy9TjDBoFq5
 P9cA==
X-Gm-Message-State: AB4q+uE2ax3xhEY8GlBpHZw4u4diouYHvWpggTxlIIXo3Vh8moVRI4FM
 ULzx9FJ3GFg+Hen4RH9U6r6KcrFMpb2O/t3+MrbvBhPKJZQVEy7BDoqOXh3PAH4p5QI=
X-Gm-Gg: AZFdTZcebp+CIXRnpn/FMA7te1jmVWTWatGLLDeFFmvC7sV1xAxZsAysXZY4ZZIbFEp
 ZEwvhDlnLdFzU6EVB/4jHEfwk2lVLuR6LCYDYhVEnQbB+4zKSxMWFh0h7OhHwr348YDslymHGzM
 G7E9QHxc26mjTHW1rnPA49cHiXcwwzkGMx8E0GYAxo3c+xF/dhZwRvtwJrAvt1l/Gw51HULEA0x
 09fBPXWj5MfsDRvkPBpu/AHLmjXUQvCiZsEtkEiVzI516cU/AOyElZEU6Rv6te3xuPD8lEk+3PF
 5MwyUEG/+9A8G5Eguaq439RQTQT4udCkFZOrmVwfqsX+I2JZdioFBTB/VADymcvhGjxrBPu77cu
 XQmo8O05YmGYzInQpc2cTclEpbaVcL35yGrg2No3LAqun+nfcvKQQNY18iKIlXlbhhD4SiFW2hM
 eKUaZ9JDQ487EPvP6sCC8QCFwqwi7iLMsdqUiLmjPRxM3HpfnNK+EgtMZJUXSEA6VWuFsMiMiDE
 U8Mq1Q1ut2yu1PKph69qeVh0HEMg4jjCsfA63TfIBfM7lveCfX/hBj9gLvMNzXAyoWMjAftCUlg
 lZb74EB+hF/aeDkg4BqWfQGGks1LswXBEvEuXrPy4FtzaN6O+po7J12wRfXI6s8aAJOlQ10ulvm
 P
X-Received: by 2002:a17:90b:1f90:b0:3b8:b73b:7334 with SMTP id
 98e67ed59e1d1-3b970029895mr2578271a91.62.1797543506894; 
 Thu, 17 Dec 2026 13:38:26 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 13:38:26 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v8 15/24] hw/arm/virt: Set proper conduit method for Realms
Date: Thu, 17 Dec 2026 15:37:48 -0600
Message-ID: <20261217213757.2945959-16-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::433;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pf1-x433.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

The HVC conduit for PSCI is not supported for Realms, so default
to SMC.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 hw/arm/virt.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 0b11f7e328cd..0ed6df4b9b9e 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -273,6 +273,11 @@ static const int a15irqmap[] = {
     [VIRT_PLATFORM_BUS] = 112, /* ...to 112 + PLATFORM_BUS_NUM_IRQS -1 */
 };
 
+static bool virt_machine_is_confidential(VirtMachineState *vms)
+{
+    return MACHINE(vms)->cgs;
+}
+
 static void create_randomness(MachineState *ms, const char *node)
 {
     struct {
@@ -2963,10 +2968,11 @@ static void machvirt_init(MachineState *machine)
      * if the guest has EL2 then we will use SMC as the conduit,
      * and otherwise we will use HVC (for backwards compatibility and
      * because if we're using KVM then we must use HVC).
+     * Realm guests must also use SMC.
      */
     if (vms->secure && firmware_loaded) {
         vms->psci_conduit = QEMU_PSCI_CONDUIT_DISABLED;
-    } else if (vms->virt) {
+    } else if (vms->virt || virt_machine_is_confidential(vms)) {
         vms->psci_conduit = QEMU_PSCI_CONDUIT_SMC;
     } else {
         vms->psci_conduit = QEMU_PSCI_CONDUIT_HVC;
-- 
2.53.0


