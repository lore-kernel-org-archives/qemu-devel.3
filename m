Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB8B606A683
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:03:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOO3M0Mf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYi7M-000422-6Y; Wed, 02 Dec 2026 06:03:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYi77-0003zs-JY
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 06:03:07 -0500
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYi75-000397-Vc
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 06:03:05 -0500
Received: by mail-pf1-x430.google.com with SMTP id
 d2e1a72fcca58-8d1aec63541so2504991b3a.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 03:03:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796209383; x=1796814183; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kwNqGZ/D+IfXAEmAucY1/3DNqeysuv8UBQnVmcqMNn0=;
 b=pOO3M0MfWJ6o0WNwmLj9q+e36y+1k3d+xdLJrgHJgVr7BJi0+iVKjnoxEYfu/fIdYa
 AGGcd0P/8fSE8sVEG/5ygDJH4eZUoLPqa1HnSGXNp0faFiJDtHjrzUJWjh1tQlrhWT4P
 LqJnWF0C6ZQ+T1xobVT62lYu1h0rgbll8bDeqjfDICkukt+hrVDRVTkiJRUcApsVdduX
 KShb96TBAcWw8N3kH/GvHBQh8JKfrxUxDdnVI7jM2AJl1Jz6bAJ8H5Jbie5wb+GgKkgC
 zMh38+IR/HaCyod5rTsCZg/oPWb+qfm612ksz9EpFYx0HDV4OaOnsMtjTGKZsrFaKgPE
 m3ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796209383; x=1796814183;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kwNqGZ/D+IfXAEmAucY1/3DNqeysuv8UBQnVmcqMNn0=;
 b=smZGxipAOEOp0CgXNgm4h9ZiMdBD3PTBwHBuC8iKfD7h2eK40EeY84Hrl5uhOc7Lkf
 TDdQzqKTCEcAj7G3lmsKrgJGFpNCgziJa4xNqjrB7oGQ7H/gVhTUXaUxIxMbj9jtcTSC
 qdH9ulDZJI6TJfE9AICTNHLoufdmDAYD92vvRWkElNZDVNcoqUeg9OH3r9A5YLA7gi5R
 xAXhEAbjlHNQH9aWvQO/W1+b/nrM6+lq0KfYX80GpjAjWWZ54DDHG5kMOINrAI2rr60h
 fPDg57gtQeYezVU1GY9C1ywS46bRf6jqpML9htVkLk22fAraOHzUdEcfb+rHPxhafqx6
 yyZQ==
X-Gm-Message-State: APuU4Z+vAJLeqvmxTIl1U95vIdEWSPD1HA2AjdwjgGlGclipBwAL/gHY
 Rygi3kI3yP8OxW4Rnc7dZmZjOe6E35NP/D9LuU+vRAmn7eZ+tbN0kppo
X-Gm-Gg: AZFdTZfd4gxlwnfQH80zkgSoNRxWhmc/y+jjIpZAIMmvAGTc/hDrDXqejLH+mL3ta4H
 +ZM+eTz2sXWtvcdGj8Jawto/T5mifE8LKkTAVKZRJT2rBNpdi1YPb45rMV815P6p0yDz/8gTms0
 kiQHEpCNpnPHwLEo2yTmPkK95KEJpd6ULo+RAtHdK5Danfo22QcqA9Ckg2FZhJDN6AFumOdgP+8
 pv8gj5m7mMmB2HpaXm0ZaFKswvQL6+KnHw/6dAPA3fhWBdInqATTxHcgW3RWGc7VcZoeCTyMAuq
 8Ki15YrlueE8t6LPpvwThgn+mDYxrDFf/+m4bhA43MxH5bcEDg0xPX7huv4J/UkIq6+usie+mzK
 SUbSjKn+6r5EdFQIn5sPUgHL1Yzl7Qhdrw+buWrfx3VdHNEQigPx2FaFQF3UG+9MQeh8ILESiNH
 CGGft4yaU/DoRv9CLpkOlobjIroTJmBoYmydgy7EIUCgzAkzzaITFML+JfMXbrGUc2VNRJUnpnx
 Wi9DJLtDTfllSLEbxRJ7vjpfsFZbzMJugia8CpKYnG0QdzjYBcLaaNYzEo+ZoZSveYaRU+8rEv/
 FSqOmRrRT2yqn78+vuX86Svgs1RLC0oqDY9zOiUFxHjtYe9fG7nr4jQ1WgIkWD0bOvNNDQrhi3j
 bW/T0Ul6MB2X3T+Wx5WCDS1+i4q54wFE=
X-Received: by 2002:a05:6a20:2f98:b0:3fa:43b:3b86 with SMTP id
 adf61e73a8af0-4014bc4a0c2mr42436282637.47.1796209382565; 
 Wed, 02 Dec 2026 03:03:02 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c8707792e8sm22120205b3a.7.2026.12.02.03.03.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 03:03:02 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 11:02:53 +0000
Subject: [PATCH 2/2] hw/watchdog/wdt_i6300esb: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-watchdog-resettable-part2-v1-2-aae51558ef35@gmail.com>
References: <20261202-watchdog-resettable-part2-v1-0-aae51558ef35@gmail.com>
In-Reply-To: <20261202-watchdog-resettable-part2-v1-0-aae51558ef35@gmail.com>
To: qemu-devel@nongnu.org
Cc: Halil Pasic <pasic@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 "Collin L. Walling" <walling@linux.ibm.com>, 
 Cornelia Huck <cohuck@redhat.com>, Eric Farman <farman@linux.ibm.com>, 
 Matthew Rosato <mjrosato@linux.ibm.com>, qemu-s390x@nongnu.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::430;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x430.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

Replace the deprecated device_class_set_legacy_reset() with the Resettable interface by implementing the hold phase in i6300esb_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/watchdog/wdt_i6300esb.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/hw/watchdog/wdt_i6300esb.c b/hw/watchdog/wdt_i6300esb.c
index 05aa20f..4d5de74 100644
--- a/hw/watchdog/wdt_i6300esb.c
+++ b/hw/watchdog/wdt_i6300esb.c
@@ -145,9 +145,9 @@ static void i6300esb_disable_timer(I6300State *d)
     timer_del(d->timer);
 }
 
-static void i6300esb_reset(DeviceState *dev)
+static void i6300esb_reset_hold(Object *obj, ResetType type)
 {
-    PCIDevice *pdev = PCI_DEVICE(dev);
+    PCIDevice *pdev = PCI_DEVICE(obj);
     I6300State *d = WATCHDOG_I6300ESB_DEVICE(pdev);
 
     i6300esb_debug("I6300State = %p\n", d);
@@ -199,7 +199,7 @@ static void i6300esb_timer_expired(void *vp)
         if (d->reboot_enabled) {
             d->previous_reboot_flag = 1;
             watchdog_perform_action(); /* This reboots, exits, etc */
-            i6300esb_reset(DEVICE(d));
+            device_cold_reset(DEVICE(d));
         }
 
         /* In "free running mode" we start stage 1 again. */
@@ -460,6 +460,7 @@ static void i6300esb_exit(PCIDevice *dev)
 static void i6300esb_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
 
     k->config_read = i6300esb_config_read;
@@ -469,7 +470,7 @@ static void i6300esb_class_init(ObjectClass *klass, const void *data)
     k->vendor_id = PCI_VENDOR_ID_INTEL;
     k->device_id = PCI_DEVICE_ID_INTEL_ESB_9;
     k->class_id = PCI_CLASS_SYSTEM_OTHER;
-    device_class_set_legacy_reset(dc, i6300esb_reset);
+    rc->phases.hold = i6300esb_reset_hold;
     dc->vmsd = &vmstate_i6300esb;
     set_bit(DEVICE_CATEGORY_WATCHDOG, dc->categories);
     dc->desc = "Intel 6300ESB";

-- 
2.53.0


