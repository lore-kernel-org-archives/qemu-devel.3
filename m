Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E4C606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSHc/jp+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYzRV-0002EV-2l; Thu, 03 Dec 2026 00:33:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzRT-0002Ds-Pq
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:33:15 -0500
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzRR-0001qe-Qa
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:33:15 -0500
Received: by mail-pg1-x532.google.com with SMTP id
 41be03b00d2f7-cded697ba49so2930613a12.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796275992; x=1796880792; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=mCUU9aKz6Z+sWswsRUHtBINF/GIIn2DEu16cfbjSVX0=;
 b=jSHc/jp+CC76HBCmQuP+9NvfNOYvPhFqBguMRYJU31BW3I5eEenW13F4vLtegInmii
 54MichH5Yr9cpWpK3Hf/wocTPWFmghGiSVstkt58uFOI0PByNd84wocZMXd9gMHcN/lD
 A2mnf9nqw0LILIiaoxN9Ck6QN5BXwRE2YOpWU+Tm9L9DJPh2KNh5eMQpWznPlaznjjEN
 cFuvy+u3zBobu83jYaixNfyxpVo+9gFUgNPG9gmoiZs/OSs6uhAqA/PgorO3hI5o2tbq
 EQgnS6DfmkQiVpK8fqPEr9qdf5TEKiTAKO5T/ke/RzUZhFwQTlx0lxfErtQ3raQ9smNY
 XHbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796275992; x=1796880792;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=mCUU9aKz6Z+sWswsRUHtBINF/GIIn2DEu16cfbjSVX0=;
 b=ZoTGLsNdl8GIzIapNb2bbeNv1AfG8dgNXxGk74gUpxZSY4q0HD+FbfCYPDa7Z1lEPB
 XtVyHhviZ7mevOHyK4z6nn2VhNsyw5cQAGkXbLqeLeiyBUoXRoils1/tXyACLnxgeuW7
 VY657KjduEMnu1M6jlpyDara6u5DvVepC67j/B44TMRaUg0pj4h40mH+hDJSApaoOGuz
 MBOWSE8DKf18caZrE1ijncCaosULZz+Tet3Fu8WFzj5VY+n0OVTsJ/ik5OeK/OqEi54x
 5/+Y+ZMsNVWvUAhKXSBaI/M12NjNfeKqYcCaFU5q9kQ+7RhRpkirqO11xrTS2plxY7K+
 60jg==
X-Gm-Message-State: APuU4Z9KoySFGfmxIbUO3NPtIRAVOT0EzcyUlAueuURNmWj/FvkTUICt
 0chexPNxtQQlOd8UhC2dMHk7bHAnCDlwosOEJ/EHx3+5N7ZRSDBaQiP3
X-Gm-Gg: AZFdTZekN+zLmHVJqB3lYq2s/bUO4zDDo6jfcZS9jXddPLBAxzBHcs3sPehevfnKikY
 T9/lQhiWcIh3DwLsY5Aea58QpU11WnBHn0PHxH9cIpaZqg+KjX3pwTcgjie4ElwuIlybOOxQP+6
 r+6AVOSV47Qgnl9EBPr1YX7Jin9ZCKWRAinyD47MQdNsPpr38dSFnz5jlVE1xPidBuYKt2vDTwZ
 s0PyfXGjSPSOX+/kfjSxBbId+wTGz11yissnMwP12Evdc4jZe6lm9F8Xfppeh18mV7zeSWvAWme
 hjhf+WmBmAll/jT0FbAKUrPlcBHatfD72oACXHA7vIQg5+ICvu5xQ5eR1QbVAQYTDPK8pFdL7Al
 +g2GmxZ0OZ4Ww0datS9GUrqncOldvDj9WOXm3oaenB6E2Ln4Y7jkv398ynYQArHoZKuAG3eRn9O
 DK7AaUzcCVt+/pG/Se7+Hy4zEBUV3H3yg+JVf49Ng8jnsuLbYIpZBNR/G73WQRM9hgPvDhX30cn
 JH5JQ7uBjeILgL+cPX1Q3JMe//cYgTOXCJxPAFrq3jGqq0PDFhyYJtEvRmSi2F4BrILwUUs1gvM
 eHhaL6HlqfquRf43Rd3UR18CuTit89DlzfeBR5Y+Qc6EP1mMPAwC32SW1sqLWtJNt6p8kJlVFnh
 Q3O9EQRTbm8sAtGZndO9lJJ+faic2NBA=
X-Received: by 2002:a17:90b:4ec5:b0:3b3:a6b0:8991 with SMTP id
 98e67ed59e1d1-3b41c96180amr40260372a91.60.1796275991703; 
 Wed, 02 Dec 2026 21:33:11 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b792474sm32286403a91.3.2026.12.02.21.33.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:33:11 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/7] hw/intc: Migrate s390x, RISC-V, SPARC, and M68k intc
 to Resettable
Date: Thu, 03 Dec 2026 05:33:06 +0000
Message-Id: <20261203-reset-intc-misc-arch-v1-0-d4a494311707@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCQAxG4auUrA3MjLSiVxEXbfrXRnCUZBSh9
 O6Odvkt3lvIYQqnU7OQ4a2uj1wRdw3J3OcrWMdqSiF1MYU9GxyFNRfhu7pwbzLzsZXDGFLbxQF
 U06dh0s9/e75s9tdwg5Tfi9b1CwzZ4Zd4AAAA
X-Change-ID: 20261203-reset-intc-misc-arch-95c7d02561be
To: qemu-devel@nongnu.org
Cc: Halil Pasic <pasic@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 David Hildenbrand <david@kernel.org>, Jason Herne <jjherne@linux.ibm.com>, 
 Cornelia Huck <cohuck@redhat.com>, Eric Farman <farman@linux.ibm.com>, 
 Matthew Rosato <mjrosato@linux.ibm.com>, qemu-s390x@nongnu.org, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, qemu-riscv@nongnu.org, 
 =?utf-8?q?Cl=C3=A9ment_Chigot?= <chigot@adacore.com>, 
 Frederic Konrad <konrad.frederic@yahoo.fr>, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Laurent Vivier <laurent@vivier.eu>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::532;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x532.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series migrates the s390x, RISC-V, SPARC, and M68k interrupt
controller devices from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the
hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (7):
      hw/intc/s390_flic: Migrate from legacy_reset to Resettable
      hw/intc/s390_flic_kvm: Migrate from legacy_reset to Resettable
      hw/intc/sifive_plic: Migrate from legacy_reset to Resettable
      hw/intc/grlib_irqmp: Migrate from legacy_reset to Resettable
      hw/intc/slavio_intctl: Migrate from legacy_reset to Resettable
      hw/intc/goldfish_pic: Migrate from legacy_reset to Resettable
      hw/intc/m68k_irqc: Migrate from legacy_reset to Resettable

 hw/intc/goldfish_pic.c  | 7 ++++---
 hw/intc/grlib_irqmp.c   | 7 ++++---
 hw/intc/m68k_irqc.c     | 7 ++++---
 hw/intc/s390_flic.c     | 7 ++++---
 hw/intc/s390_flic_kvm.c | 7 ++++---
 hw/intc/sifive_plic.c   | 7 ++++---
 hw/intc/slavio_intctl.c | 7 ++++---
 7 files changed, 28 insertions(+), 21 deletions(-)
---
base-commit: 3c061218fcf37a98c944ecb88cff56f94f5c0a43
change-id: 20261203-reset-intc-misc-arch-95c7d02561be

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


