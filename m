Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC9E606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 18:38:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WyskOtVP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYSjf-0002cl-Qq; Tue, 01 Dec 2026 13:37:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSjY-0002c9-AD
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:37:45 -0500
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSjW-0007Kg-4n
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:37:44 -0500
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-8b2382bf051so6341665b3a.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 10:37:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796150260; x=1796755060; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=xB6VyEh6rgypqtme1HAByNOsOm2E5VDfOA8mpSReJ8g=;
 b=WyskOtVPwopL9+/IPttumrowNFOibXBE4A6XXyf/2wlbZCh9I2pVqc0q1WiWqeBHfR
 zLSqIH3hBccOVpuY39s4bUzLsT9k6Kliaq0KrGKPNd/qOOPMFTJwClpGWp11PWSNB15q
 Rs2B9v84nIowEXDJ4W1Xyw2lp8HsnE4yeDJJ8vxTajOMsTY8FywiRUpKg9mIsVr+8rOI
 GM2P/s6jbIOFKz9GFjzaFTEiCKkxzX9oPavrAhmoBDz2nThyKkdlgo/4shHy3Hj0E+gx
 ThPmOzvo131K1p87C+9jVxjGZuWZgE6/4AZsFjDDCEFe2kLCpWCFImyXGwcBfigeEtbz
 jWZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796150260; x=1796755060;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=xB6VyEh6rgypqtme1HAByNOsOm2E5VDfOA8mpSReJ8g=;
 b=IIzNi6Eg6zJEOm+Th8S3GcbFPtw0SycrdIEAiVjEYmmnL7dJu+JbS3yMniR/Fjog+v
 CYJtHizQWgr4bU6ixc6qebDFBAD6P8ycRaRQIbWCxuaXVpnYJ8b7zjuUkfBr06luDfdB
 TvMoZ56V3M3s95kaOPjIR/xYlPy/EXTM66GiCx2wiy3B745rqPdwkd5DL9v/Tsq6dZaj
 y0W3T7fchixrTriuDGEESHkA9IB+/cIJiJghciTEQMZDlXgdIUGGGytat8BcnAdxv/zE
 gaLA5LDwlnr31Vrz1ejaNS5c5L5Tv1shQ7mjyymGMYF/4f3OMOM0fYzE6t8Qw8BADn1P
 rE6A==
X-Gm-Message-State: APuU4Z/FoIsyWtut092tT2qKqF2x21asednDHan+BsregtAzf3CYwWio
 PKBDYlznGXXAj1F7521G+nCjmVTAgXg5/L7XD5kkieAsVGf0kDRILXtJ
X-Gm-Gg: AZFdTZciuk95XGtaF+H/4i1q5z5lOn0pWZWNlGO5W/qUlVib3TUBcpZJ8ot0pDhHLnP
 1NpaQlQU1c4U24GqWjfiv4+KNIC5L7eDko5fOh3Hqie5Y2Nlutd4nlPtamhmvyBwMW4ofnD3ecR
 RvkrM8r7X8E/Hzbhv4uNP2fAZWpb9qRYpU/edO1AehCN20C98Ih8CXsBmt6n4lJUbqzQTVy+/dV
 PVJP3zFh9FzZ2Y+Rr+sxk1JsO4dGE+eK08czcqXpttLSr95N9m+Ct8gmRQ4xqyLZAs9+KGDfvPS
 87+/33CCna+ew+u9mHYaAq/CbnwfZTtiWQsOAbHoPgdQfsH3OGlE1Skytrfp28w0u/hKY468Y04
 nWYordp+c3XHvGh1AVPEtel2ezZksJr/7KcNA58+YqpPzOILCxU9qFaIqPQ1nwM8v/1qjYOkU8g
 PQ0a8IuMX+/HpKOH//1+3OIaAXRVR4DPdIsw9vVXnr3RycGT7fJLkM9ZtrB5DXIRGvGrQLaS/58
 PT9JbJBasDGsijv47MCepRNvjdwQrfENAgB+TpGLa+5cxcoorimfGILwBMkAyvbKpUvXAdoRtie
 os6INI0d1dgJkgYYizcE4pLCcbcqvjCgG9qnQ1ZarCvhbgznU+QHD0Z3osYcrnJH695UXOFCcXP
 0bcVS+xPzJt8IeCLaYmvrd9OY2MbHwzM=
X-Received: by 2002:a17:902:cec4:b0:2df:8382:918b with SMTP id
 d9443c01a7336-2f03edd6e5amr405130665ad.0.1796150260368; 
 Tue, 01 Dec 2026 10:37:40 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f17040cc30sm7805165ad.16.2026.12.01.10.37.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:37:39 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/4] hw/i386/kvm: Convert KVM in-kernel devices to
 Resettable interface
Date: Tue, 01 Dec 2026 18:37:38 +0000
Message-Id: <20261201-i386-kvm-resettable-v1-0-533d6089e8e9@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw6CMBBG4Vchs3aStkIjvopxUcqvjhc0nUpMC
 O9ugeW3OGciRRIoHauJEkZReQ8FdldRvIXhCpa+mJxx3jpjWfYHz4/xxQmKnEP3BNdtbEJft4A
 3VMpPwkV+6/V03qzf7o6YlxXN8x/I73tddwAAAA==
X-Change-ID: 20261201-i386-kvm-resettable-49c5ad49ee60
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 David Woodhouse <dwmw2@infradead.org>, Paul Durrant <paul@xen.org>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::429;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x429.google.com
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

Convert the KVM devices in hw/i386/kvm/ (PIT, PIC, IOAPIC, and Xen
overlay) away from the deprecated device_class_set_legacy_reset()
wrapper to the ResettableClass interface (hold phase), moving towards
removing the legacy_reset callback from DeviceClass once all callers are
migrated (as noted in include/hw/core/qdev.h).

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (4):
      hw/i386/kvm/i8254: Convert to Resettable interface
      hw/i386/kvm/i8259: Convert to Resettable interface
      hw/i386/kvm/ioapic: Convert to Resettable interface
      hw/i386/kvm/xen_overlay: Convert to Resettable interface

 hw/i386/kvm/i8254.c       | 7 ++++---
 hw/i386/kvm/i8259.c       | 7 ++++---
 hw/i386/kvm/ioapic.c      | 9 +++++----
 hw/i386/kvm/xen_overlay.c | 5 +++--
 4 files changed, 16 insertions(+), 12 deletions(-)
---
base-commit: bbece0805c03c25f51a8cd89c39142f4f76a6567
change-id: 20261201-i386-kvm-resettable-49c5ad49ee60

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


