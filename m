Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A56F606A33B
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:07:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qIjy1CG3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYqbC-0007tV-4S; Wed, 02 Dec 2026 15:06:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYqbA-0007tD-NO
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:06:40 -0500
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYqb9-0000xi-2o
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:06:40 -0500
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2f0621eec70so98330215ad.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 12:06:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796241997; x=1796846797; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=RodYKmEneZyls08v+DMs4YQEqRo5aX9DN05pFxhYWmA=;
 b=qIjy1CG3KKjEFx/KWS4DbwAtrmhvRRXyafhA6wO8K88AeTWqDKAJlkbdww86PpCM91
 svcHcQ8GTxu1ZQtPypVu9MDRVTWNFYBtapnFVqd7n1TKs3SVfGpdtTzTHCrOSaRrk4+Q
 9/SbHd2ORhQdDJMus8FE9XHPhhBfQf5nUcaWcHMIVwEEi/MKNzKjHnFiywqTrcmL1vV8
 TQck5AbnnWB3gGCalmaSVxFX+SgvJwwJvAb7KW41cqDAJQsey9zB2DRKvRsUcMb/7DBA
 cNKCQse2zXbnyQ3Hm1uLFW5nvDNAcHRkrcBb+eNaMBR5LRk/pDCvGbN+pCl6ccGMAMc7
 Fl2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796241997; x=1796846797;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=RodYKmEneZyls08v+DMs4YQEqRo5aX9DN05pFxhYWmA=;
 b=PS409YL9o7OUxZbpjfiohGaIcA24//2ByQ3+rhSsFHKNDZvFuIDLgZhuJ/8/SOBtbn
 nFtHQE36jRbSg+HK+dhlljZfIHyzGmqd7o0LVBGD3RBwknn7tK4aVPCE6hQPHO0mLcyn
 p/tLtPsJo5u3Gf/vpISLJ+phFg0zVCfkycGnZl0nXhLrN2daYxBNao8OmuY/DN8KwEHQ
 +m+wnfhxgaUneIvAXQKg3VFmCeLBvg2ZWCK0QHeZpeM0TZx6VvQQHRHIpeR3EYXAQi5P
 FPR0Sjg0yUlkDvMkAhERMhX4d5UoqVZ0eMUgSVN7r2oXQD8Mu3FGIFEzyG2ee/SuLEw8
 IpRw==
X-Gm-Message-State: APuU4Z+yufyxCFJXmme4LDP3mUBFnJq6qMcu+cKDYNTvSKLz7zPfGe9e
 mhArW7HPjR+ZLAPmkfb8yswq96U6kocY1FzJOjawahpXcZUCVSuVv1MDth+V1Zwz
X-Gm-Gg: AZFdTZea2VernBtlq+VV10ygWLOESOsNdHsxf8CbU77P4z+Nm/Mr8pjsY9yfAwEloS9
 jbvSNYt2VyiC/IY7jbznjCaaS4hrBxSu1R3ZEEvh6YfFQjNN1QUCtpDUj3rrKbusecaYMgpgkQG
 6+vk84sWD7KFT1bomcXeH/BGiEXHSbZquRTmWJrHUvhMr6Ev+0MsQF3R1/O9bLa8M1gPSc9gXz2
 bK6zeS+FiPcnaig9+siVXQHmPCVd7EcXBqDMzv5URJOG32I3+s76SxhNXIJgme23Ri6sEyFb51o
 oiRZ09fANoQJmdu7LpjnYHCImJsLI6WkKzIrwhzymqgXORTlRd5bmdMJ+yJgUkaHTiXK9yWSZP7
 rCx/VCswwvyIb29vLaoKjF/hr0tCiKLbKxVqmV2N/KJbzrP+mk+jvrupQggnUCXH/McK0Sh5PL5
 XgKzdxSWCyjoKjxwyIAuJVTPDM2AKhW3fFw0rRfNMRiAj5xr+bLeBq76Xh9Yp+MnlTKwX3Qh3Ag
 HR1x7SiDQiS+ulggc/mwUuBhy4hZf8C6LIgADxa4GJ1TbMgQKra7hkjC0i/+LShyhSYHubopCbM
 t09cVdy37qiP6tjS0BBFp4BiqIkApWgdZPHppKm3V2LRCmNKWy4R6It5a0WgeP31OQKeEbRi/l+
 J+ZnLUfxFjS3GnznoGC25P3U/eYWg8Zc=
X-Received: by 2002:a17:903:2282:b0:2f0:82df:b8a6 with SMTP id
 d9443c01a7336-2f082dfbfa2mr363605435ad.59.1796241997341; 
 Wed, 02 Dec 2026 12:06:37 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f15f6c27cfsm38365485ad.35.2026.12.02.12.06.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:06:36 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/5] hw/net/can: Convert CAN devices to Resettable
 interface
Date: Wed, 02 Dec 2026 20:06:34 +0000
Message-Id: <20261202-can-resettable-v1-0-dbfd4515c57f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIKGbnJinW5RanFpSkpiUk6prlJZoapxkmmaWbGasBNRUUJSallkBNjA
 6FsIvLk3KSk0uAZmiVFsLABu8a+pyAAAA
X-Change-ID: 20261202-can-resettable-2fa53b5f6c63
To: qemu-devel@nongnu.org
Cc: Pavel Pisa <pisa@cmp.felk.cvut.cz>, 
 Francisco Iglesias <francisco.iglesias@amd.com>, 
 Vikram Garhwal <vgarhw@gmail.com>, Jason Wang <jasowangio@gmail.com>, 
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

Convert the remaining CAN devices in hw/net/can/ from the deprecated
device_class_set_legacy_reset() API to the three-phase Resettable
interface by implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (5):
      hw/net/can/can_kvaser_pci: Convert to Resettable interface
      hw/net/can/can_mioe3680_pci: Convert to Resettable interface
      hw/net/can/can_pcm3680_pci: Convert to Resettable interface
      hw/net/can/ctucan_pci: Convert to Resettable interface
      hw/net/can/xlnx-versal-canfd: Convert to Resettable interface

 hw/net/can/can_kvaser_pci.c    | 7 ++++---
 hw/net/can/can_mioe3680_pci.c  | 7 ++++---
 hw/net/can/can_pcm3680_pci.c   | 7 ++++---
 hw/net/can/ctucan_pci.c        | 7 ++++---
 hw/net/can/xlnx-versal-canfd.c | 7 ++++---
 5 files changed, 20 insertions(+), 15 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261202-can-resettable-2fa53b5f6c63

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


