Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 421D5606A334
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IeL2GjEc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYzZR-0007YG-Tu; Thu, 03 Dec 2026 00:41:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzZN-0007Y2-7D
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:41:25 -0500
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzZL-0002jX-It
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:41:24 -0500
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2f037bc348dso108902535ad.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:41:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796276482; x=1796881282; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=NHmq8qFqqFg1ImUaZcYJlFunneb6Hk668sMzRRDXHM8=;
 b=IeL2GjEcI5Pm27RsMae+q1x/EWu7EIGr/C3BDGZNMfFvDMoCxL43Aw+abGB5F/XtbC
 czg0tnFWY0MxpX0nW10hCiBfVt2RCiJkyxSIeLPn8cu+de8V3AbOejFnNUE00dc2BpgW
 rN0RqSL0ttS/jwp6bfE62j7BaNEFQq4Lt5x1ZL1QOZA9JFxENrtOqoyIRJ7Eq/QuwsbI
 49FdZks3mJar1OjOzVOn+lzm9fxZcXTZ0HLRokPh1vLXBFaF1DGtORWecnkiU47rcNvr
 hQegWLZXyCBvf51gzhBFf8g1VryHtCFgxXsJNjOnWkYVET8sbMg+oy9cAlxyhGrfqK9y
 aO/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796276482; x=1796881282;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=NHmq8qFqqFg1ImUaZcYJlFunneb6Hk668sMzRRDXHM8=;
 b=FIV3zWq5dASY40LA7iHokHfDVED6IGWBv7h9L0ULWPj1E2v1yc5HsBRAPlQUHfiIoc
 6urpPB+Dt9diApyjq/8YT53JVcuxbg1O7U5V47x8xYNLqX0sn6tl7xNUeenRg4gM9POv
 I6CrWvdCKzBxVbhf4b59Ny7G444sdpYZZYgP8KY+JKtymsB/PYztDWQTw0y5xMMHxYNb
 v3n6g+pgvhxQ2oE3jUh67UeBr/VsRxk0Kfqmiav6fir6GNjeN5QOSL7lnZD27eTiDWFn
 q6ReRP0qYA6fheUi7S3qWODCUX9jr6tWfOv74zNp9bWdK1VlS0TO/GWjJo5Eb5wOZKDS
 xbog==
X-Gm-Message-State: APuU4Z/buLTwwGWxbqrY0gA8H/ARW6x1hhBVLrEUAW4mo35O8mfxS6Vp
 K8tayHKP/Ke8C8qWx8xOXESz1I7HFsPJHC2UIXbGSlvH1CTWnLANNWvv
X-Gm-Gg: AZFdTZclRUelk8eJmg3cADU5hDYrXLbwRKcFqBfbfycccshNWSHrkj0iz5GSdqb/1eS
 oFPvuT2wzmlsvNl9tV4ncbfaPzXrLAjQ4mA47SYdkQ66KXibqqxjGeb0OaVDgEpOFdA7hUOd3h7
 zFeAkGEudP1dJQDWrqS/PfnDKBeRgw5QUx5QlyEBzMD7XFXJ71vh258VrZMT8e1BoxZUDi0Mz8L
 of/F52DNZC1Apl9av/iYPObWp2p/WvNOwUH8Cw1iweSxU2fDyrAWtWUK/nRY5CfC6gRPYLg+l8R
 guTDwyv9Z1nikRd2rWUzDTFYB/I2K9bPjp5PLrt/+nSDH4WacLBGOPH7Oa9YwDVqVdSv7iL7E9d
 XjQH+VLNKZKh3MyENfe90SLDzlwHbvegDIzFv0k0nB9i82oplQbBjcVwvg1zOA6A7PEnDUtALZ/
 2Jbf8Dgl51C65H98D28wA9g2ExvgNqqYtnscZObSdEf6wZuEsmO8cNdO5LQROY45MrnRisy8rJh
 N+rPTZbSXuvi2QY6vghL2tAN8UqeplYxD09099LeWFRhPRxfj1Ve17fSjiCRfRNYfnNp7hvj5tz
 4jvMIToWSk20lGGPacEE84umdzxBti366q+0O5GY1SU0mumfcEDmmOzMGPt2HQ/KCEUKjlrGsOU
 NOBdYd9hTjxHmlt5KCMOGTlTxQTsamCQ=
X-Received: by 2002:a17:903:19cb:b0:2ef:f37c:722 with SMTP id
 d9443c01a7336-2f03f1cfac2mr455755685ad.17.1796276481859; 
 Wed, 02 Dec 2026 21:41:21 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03ee84294sm210659785ad.9.2026.12.02.21.41.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:41:21 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/3] hw/intc: Migrate x86 interrupt controllers from
 legacy_reset to Resettable
Date: Thu, 03 Dec 2026 05:41:18 +0000
Message-Id: <20261203-reset-intc-x86-v1-0-96c6f6b3e4a3@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWTtJKUKEqxgWOPzouKikUwgJ4
 e5WWX6L93YyRIVRV+wUsarpJ2SUl4LkNYQnWMds8s43pXcVRxgSa0jC263h2lVXtFJLO4yUozl
 i0u0/vPenbXm8Iel3oeP4Aj6hzeZyAAAA
X-Change-ID: 20261203-reset-intc-x86-5034e9c5c9ad
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::635;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x635.google.com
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

This series migrates the x86 interrupt controller devices (apic_common,
i8259, and ioapic) from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the
hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (3):
      hw/intc/apic_common: Migrate from legacy_reset to Resettable
      hw/intc/i8259: Migrate from legacy_reset to Resettable
      hw/intc/ioapic: Migrate from legacy_reset to Resettable

 hw/intc/apic_common.c | 7 ++++---
 hw/intc/i8259.c       | 7 ++++---
 hw/intc/ioapic.c      | 8 +++++++-
 3 files changed, 15 insertions(+), 7 deletions(-)
---
base-commit: 3c061218fcf37a98c944ecb88cff56f94f5c0a43
change-id: 20261203-reset-intc-x86-5034e9c5c9ad

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


