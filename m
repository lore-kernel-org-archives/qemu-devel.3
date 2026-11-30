Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 052A8606A329
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:34:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YYyDASzE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY2RH-0005FG-Hb; Mon, 30 Nov 2026 09:33:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2RA-0005B5-MX
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:33:00 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2R5-0006Z2-GL
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:33:00 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8d2d4cdb478so1469485b3a.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 06:32:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796049174; x=1796653974; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=VnVnqH0SIltnztl6xmA0lhLdqRU+II7ZHcfW0NF832o=;
 b=YYyDASzEZ915CHVcLujPBv+eTP1UkBDNjvIzEA1ONHXoneN5mXSiRm1zaF9PvPH7rR
 Utr+agqlLCrawCuWG6gRbPF4O6GNpSSQGZNVo/OwPOZNJ7YLMg63qw/ihV/G0UVaLPW9
 TaLatG8RwLwJO/85ODUVRLmCDleV7bpTiKA9DIgt6JDtoxPLxyHOhg1pIyF/kURF20V7
 xlvR8FcjZ+J6gXZIKKOUBJDdleREck3utYU4ZFkg6qHyzFdFZMdJDTDXvyhyO1+sLhZI
 hM5NRPrhb9Vn45/Bi/7RMuMCv5RkaWI/apHneYxYPcl4ziid840vw+xqOq+Bk5b4ssIQ
 yXfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796049174; x=1796653974;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=VnVnqH0SIltnztl6xmA0lhLdqRU+II7ZHcfW0NF832o=;
 b=w3CmmMHvuiDUunWH8ch/sU4TgygzxLA1A5UQ8gFSj/grhxS+DjwwdutS3MlUJNAZ5c
 F/ZJGb8cePgdjT4MGM+/kVPDRMHQzLAYohk2XVx33ac/mXllB+ssDoo8KGM4scdfHwc5
 QZQ1AHlbZCFVgr1+v3FyiZLUp4fA4grA1H7bp6DROJNXDrVhe8k1kJPioEODa9fIC1kj
 OLNaen/izu6g3rnXM8NRYBhQPh2K3TM7ggTLLUNhFSq8CxAcWtJ8UPElwM7oIILfm5Zo
 SwbDt+riBU42SEyyzPLBYnMG73rWZIrPxQEk9wgBO6055UKT1kZmSy871xSXaiuGFcOY
 pEGA==
X-Gm-Message-State: APuU4Z8tNIN2OFwuKMF6q/xsxHoXkhOYHqO40u7dx5gzJNwK/tGz1wl2
 IKNwHdXe9n5b1zRs8MOpMJldEydyLXtM38JS76TGFqXZuz09GIs9awZs
X-Gm-Gg: AZFdTZc7IIBA5hNOD8xMGNaeIFbLbA1OqPzxBVGo+qgNEFl1iPuhNR6OH8y0ZMaxKpF
 pejkazvfimrDtED9Iz0DKBqGZ6urPqCT0odS0Ob0uBf/ASxCfsioPK9iG31H/I/HzESTB9SL36h
 ZCRSslFDVXc1AC9I3TjFJPKdIX2BZ8NnR/PFps1nvjp7Ox9ErsP2KMLxYWdRiG9OGxBmFQMk/Fv
 rodJ6sYamBCEamvAGVpPOR83V+50ouoWADZ7r7+yTr3+8RDjmF3993UMwdcicuumwIfQR3VypL7
 9OPw9VhiP1asYUZ/izCGtHJc+eqWpRtyu8ieSOW7YXgv2Es/w9qqPzNcegZGRatvEKpGA+dVJcr
 PPDdgol0Y7zopkEmjdBjzQuzrlIUIXtdCz4G+Il6ftB7G/wPOW0/NtMVrc3kXGQYtXblwf3nKrv
 L/fbiCYYYERDN7TSvl7p5dPWAwNQJat2tinvj9RnejR3mY18exkyBSY2HQS0lVUTDNWAJX5KVz9
 FPsaaomJ9AICcVIquFBqYqK8XWklz2Aswh7OrJx5ZjdEGNyI9HpZyxLrNnEX0egz6I1KRRbcJhd
 QOAi6GYVcC9ZgUpdNC+tkTTqbQXnzRcqI7i98uHsULMR4FgclwePL4Q8XcLfUISS44odpFggDDA
 3nAi3FdQQJLqgUpbFwpUGpo2RW6+jpSc=
X-Received: by 2002:a05:6a20:7d8b:b0:3eb:a7ca:4d71 with SMTP id
 adf61e73a8af0-4014e0636damr44314763637.43.1796049173755; 
 Mon, 30 Nov 2026 06:32:53 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c873c1cfa0sm17685591b3a.48.2026.11.30.06.32.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:32:53 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/3] hw/input: Convert remaining input devices to
 Resettable interface
Date: Mon, 30 Nov 2026 14:32:51 +0000
Message-Id: <20261130-input-resettable-v1-0-e5c5893abf4f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBG4avIrA0kRgL1KsVFor92SomSiVIQ7
 95Yl9/ivYMEiSHUVQcl7Cy8xAJTVzS8fJyheCymRjfOGKsVx3XLKkGQsw8fKGedN3oKdmwfVLI
 1YeLvf/nsb8sW3hjy9aHz/AFUahF+dAAAAA==
X-Change-ID: 20261130-input-resettable-636a10fb3d49
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, qemu-ppc@nongnu.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42c.google.com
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

Convert the remaining input devices in hw/input/ from the deprecated
device_class_set_legacy_reset() interface to the Resettable interface
(hold phase).

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (3):
      hw/input/adb-kbd: Convert to Resettable interface
      hw/input/adb-mouse: Convert to Resettable interface
      hw/input/pckbd: Convert to Resettable interface

 hw/input/adb-kbd.c   |  8 ++++----
 hw/input/adb-mouse.c |  8 ++++----
 hw/input/pckbd.c     | 14 ++++++++------
 3 files changed, 16 insertions(+), 14 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261130-input-resettable-636a10fb3d49

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


